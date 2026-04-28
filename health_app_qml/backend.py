from PySide6.QtCore import QObject, Slot
import sqlite3
import pandas as pd


class Backend(QObject):
    def __init__(self):
        super().__init__()

        self.conn = sqlite3.connect("health.db")
        self.cursor = self.conn.cursor()
        self.current_user = ""
        self.current_age = 0

        self.cursor.execute(
            """
            CREATE TABLE IF NOT EXISTS users(
                username TEXT PRIMARY KEY,
                password TEXT,
                age INTEGER
            )
            """
        )
        self._ensure_user_schema()

        self.food_path = "data/food_calories.xlsx"
        self.food_columns = ["Food", "Calories_per_serving", "Category"]
        self.food_data = self._safe_read_excel(
            self.food_path,
            self.food_columns,
        )
        self.diet_data = self._safe_read_excel(
            "data/diet_plans.xlsx",
            ["Disease", "Age_Min", "Age_Max", "Diet_Plan"],
        )

        self._reset_daily_metrics()

    def _safe_read_excel(self, path, required_columns):
        try:
            dataframe = pd.read_excel(path)
        except Exception:
            dataframe = pd.DataFrame(columns=required_columns)

        for column in required_columns:
            if column not in dataframe.columns:
                dataframe[column] = pd.Series(dtype="object")

        return dataframe

    def _ensure_user_schema(self):
        self.cursor.execute("PRAGMA table_info(users)")
        existing_columns = [row[1] for row in self.cursor.fetchall()]

        if "age" not in existing_columns:
            self.cursor.execute("ALTER TABLE users ADD COLUMN age INTEGER DEFAULT 18")
            self.conn.commit()

    def _reset_daily_metrics(self):
        self.calories = 0
        self.steps = 0
        self.burned = 0
        self.water = 0
        self.sleep = 0.0

        self.calorie_history = []
        self.step_history = []
        self.burn_history = []
        self.water_history = []

    def _clean_text(self, value):
        return str(value).strip()

    def _safe_int(self, value, default=0):
        try:
            return int(value)
        except (TypeError, ValueError):
            return default

    def _status_from_score(self, score):
        if score >= 85:
            return "Excellent"
        if score >= 70:
            return "Balanced"
        if score >= 55:
            return "Building Momentum"
        return "Needs Attention"

    def _priority_from_score(self, score):
        if score >= 80:
            return "Maintain Rhythm"
        if score >= 60:
            return "Focus on Consistency"
        return "Prioritize Recovery"

    # LOGIN
    @Slot(str, str, result=bool)
    def login(self, username, password):
        username = self._clean_text(username)
        password = self._clean_text(password)

        if not username or not password:
            return False

        self.cursor.execute(
            "SELECT username, age FROM users WHERE username=? AND password=?",
            (username, password),
        )
        row = self.cursor.fetchone()

        if row is None:
            self.current_user = ""
            self.current_age = 0
            return False

        self.current_user = row[0]
        self.current_age = self._safe_int(row[1], 0)
        self._reset_daily_metrics()
        return True

    # SIGNUP
    @Slot(str, str, int, result=bool)
    def signup(self, username, password, age):
        username = self._clean_text(username)
        password = self._clean_text(password)
        age = self._safe_int(age, 0)

        if not username or not password or age <= 0:
            return False

        try:
            self.cursor.execute(
                "INSERT INTO users (username, password, age) VALUES (?,?,?)",
                (username, password, age),
            )
            self.conn.commit()
            return True
        except sqlite3.IntegrityError:
            return False

    @Slot(result="QVariantMap")
    def current_profile(self):
        return {
            "username": self.current_user,
            "age": self.current_age,
        }

    # FOOD LIST
    @Slot(result="QVariantList")
    def get_foods(self):
        if "Food" not in self.food_data:
            return []

        foods = self.food_data["Food"].dropna().astype(str).tolist()
        return sorted(set(food.strip() for food in foods if food.strip()))

    # ADD FOOD
    @Slot(str, result=int)
    def add_food(self, food):
        food_name = self._clean_text(food)
        if not food_name:
            return self.calories

        row = self.food_data[
            self.food_data["Food"].astype(str).str.casefold() == food_name.casefold()
        ]

        if not row.empty:
            cal = self._safe_int(row.iloc[0]["Calories_per_serving"], 0)
            self.calories += max(cal, 0)
            self.calorie_history.append(self.calories)

        return self.calories

    @Slot(str, int, result=bool)
    def add_custom_food(self, food_name, calories):
        food_name = self._clean_text(food_name)
        calories = max(self._safe_int(calories, 0), 0)

        if not food_name or calories <= 0:
            return False

        updated_food_data = self.food_data.copy()

        for column in self.food_columns:
            if column not in updated_food_data.columns:
                updated_food_data[column] = pd.Series(dtype="object")

        new_row = {column: "" for column in updated_food_data.columns}
        new_row["Food"] = food_name
        new_row["Calories_per_serving"] = calories
        new_row["Category"] = "Custom"

        updated_food_data = pd.concat(
            [updated_food_data, pd.DataFrame([new_row])],
            ignore_index=True,
        )

        try:
            updated_food_data.to_excel(self.food_path, index=False)
        except Exception:
            return False

        self.food_data = updated_food_data
        return True

    # STEPS
    @Slot(int, result="QVariantList")
    def add_steps(self, meters):
        meters = max(self._safe_int(meters, 0), 0)
        steps = int(meters / 0.8)
        burn = int(steps * 0.04)

        self.steps += steps
        self.burned += burn

        self.step_history.append(self.steps)
        self.burn_history.append(self.burned)

        return [self.steps, self.burned]

    # WATER
    @Slot(int, result=int)
    def add_water(self, ml):
        ml = max(self._safe_int(ml, 0), 0)
        self.water += ml
        if self.water > 2500:
            self.water = 2500

        self.water_history.append(self.water)
        return self.water

    # SLEEP
    @Slot(float, result=float)
    def add_sleep(self, hours):
        try:
            hours = float(hours)
        except (TypeError, ValueError):
            hours = 0.0

        hours = max(hours, 0.0)
        self.sleep = round(min(self.sleep + hours, 12.0), 1)
        return self.sleep

    # BMI
    @Slot(float, float, result=float)
    def bmi(self, weight, height):
        try:
            weight = float(weight)
            height = float(height)
        except (TypeError, ValueError):
            return 0.0

        if weight <= 0 or height <= 0:
            return 0.0

        height = height / 100
        return round(weight / (height * height), 2)

    @Slot(float, result=str)
    def bmi_category(self, bmi_value):
        try:
            bmi_value = float(bmi_value)
        except (TypeError, ValueError):
            return "Pending"

        if bmi_value <= 0:
            return "Pending"
        if bmi_value < 18.5:
            return "Underweight"
        if bmi_value <= 24.9:
            return "Healthy"
        if bmi_value <= 29.9:
            return "Overweight"
        return "High Risk"

    # DISEASE LIST
    @Slot(result="QVariantList")
    def get_diseases(self):
        if "Disease" not in self.diet_data:
            return []

        diseases = self.diet_data["Disease"].dropna().astype(str).tolist()
        cleaned = [disease.strip() for disease in diseases if disease.strip()]
        return sorted(set(cleaned))

    # DIET
    @Slot(str, int, result=str)
    def diet(self, disease, age):
        disease = self._clean_text(disease)
        age = self._safe_int(age, 0)
        disease_key = disease.casefold()

        if not disease or disease_key == "general wellness":
            return (
                "General wellness focus: choose lean protein, vegetables, fruit, "
                "whole grains, and keep hydration steady through the day."
            )

        if age <= 0:
            return "Add a valid age to unlock the recommended diet plan."

        rows = self.diet_data[
            (self.diet_data["Disease"].astype(str).str.casefold() == disease_key)
            & (self.diet_data["Age_Min"].fillna(0).astype(int) <= age)
            & (self.diet_data["Age_Max"].fillna(0).astype(int) >= age)
        ]

        if not rows.empty:
            return str(rows.iloc[0]["Diet_Plan"])
        return "No plan available for the selected disease and age."

    # AI SCORE
    @Slot(float, result="QVariantList")
    def health_score(self, bmi_value):
        try:
            bmi_value = float(bmi_value)
        except (TypeError, ValueError):
            bmi_value = 0.0

        if 18.5 <= bmi_value <= 24.9:
            bmi_points = 20
        elif bmi_value > 0 and (17.5 <= bmi_value < 18.5 or 25 <= bmi_value <= 29.9):
            bmi_points = 14
        elif bmi_value > 0:
            bmi_points = 8
        else:
            bmi_points = 10

        step_points = min(int((self.steps / 10000) * 25), 25)
        water_points = min(int((self.water / 2500) * 20), 20)

        if 7 <= self.sleep <= 9:
            sleep_points = 15
        else:
            sleep_points = min(int((self.sleep / 8) * 15), 15)

        if self.calories == 0:
            calorie_points = 10
        elif 1600 <= self.calories <= 2400:
            calorie_points = 20
        elif 1200 <= self.calories < 1600 or 2400 < self.calories <= 2800:
            calorie_points = 14
        else:
            calorie_points = 8

        score = max(0, min(100, bmi_points + step_points + water_points + sleep_points + calorie_points))
        return [score, self._status_from_score(score)]

    # COACH FEEDBACK
    @Slot(float, str, result="QVariantMap")
    def health_feedback(self, bmi_value, disease):
        score_data = self.health_score(bmi_value)
        score = self._safe_int(score_data[0], 0)
        status = str(score_data[1])
        disease = self._clean_text(disease)

        comments = []

        if self.steps < 8000:
            comments.append(
                f"Add about {max(8000 - self.steps, 0)} more steps to build stronger daily activity."
            )
        else:
            comments.append("Step count is strong. A short mobility walk in the evening can support recovery.")

        if self.water < 2000:
            comments.append(
                f"Drink roughly {max(2000 - self.water, 0)} ml more water to improve hydration and focus."
            )
        else:
            comments.append("Hydration is on track. Keep water intake spaced evenly through the day.")

        if self.sleep < 7:
            comments.append("Aim for 7 to 8 hours of sleep to improve recovery, mood, and appetite balance.")
        elif self.sleep > 9:
            comments.append("Sleep is above the usual target. Keep a consistent sleep window and check energy levels.")
        else:
            comments.append("Sleep duration is in a healthy range. Keep bedtime consistent for better recovery.")

        category = self.bmi_category(bmi_value)
        if category == "Underweight":
            comments.append("BMI is low. Add protein-rich meals and nutrient-dense snacks to support healthy gain.")
        elif category == "Healthy":
            comments.append("BMI is in the healthy range. Maintain it with balanced meals and regular movement.")
        elif category == "Overweight":
            comments.append("BMI is slightly elevated. Pair daily walking with higher-fiber meals and portion control.")
        elif category == "High Risk":
            comments.append("BMI is high. Prioritize lower-sugar meals, steady activity, and professional follow-up.")
        else:
            comments.append("Enter height and weight to unlock BMI-based coaching.")

        if self.calories == 0:
            comments.append("Log your meals to make the calorie analysis and nutrition suggestions more accurate.")
        elif self.calories < 1400:
            comments.append("Calories are low so far. Add a balanced meal or snack to avoid fatigue later in the day.")
        elif self.calories > 2500:
            comments.append("Calories are trending high. Choose a lighter next meal with vegetables and lean protein.")
        else:
            comments.append("Calorie intake looks balanced. Keep choosing fiber-rich meals with steady protein.")

        if disease and disease.casefold() != "general wellness":
            comments.append(
                f"Keep your meals aligned with the {disease} plan and review salt, sugar, and fat choices carefully."
            )

        return {
            "score": score,
            "status": status,
            "priority": self._priority_from_score(score),
            "dietPlan": self.diet(disease, self.current_age),
            "comments": comments[:6],
        }

    # GRAPH
    @Slot(result="QVariantList")
    def get_graph_data(self):
        return [
            self.calorie_history,
            self.step_history,
            self.burn_history,
            self.water_history,
        ]
