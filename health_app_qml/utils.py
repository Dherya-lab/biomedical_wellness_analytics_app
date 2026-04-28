import pandas as pd

# Load Excel files
diet_df = pd.read_excel("data/diet_plans.xlsx")
food_df = pd.read_excel("data/food_calories.xlsx")


# ===== FOOD FUNCTIONS =====

def get_categories():
    return list(food_df["Category"].dropna().unique())


def get_foods(category):
    return list(food_df[food_df["Category"] == category]["Food"])


def get_calories(food):
    row = food_df[food_df["Food"] == food]
    if not row.empty:
        return int(row.iloc[0]["Calories_per_serving"])
    return 0


# ===== DIET FUNCTION (FIXED) =====

def get_diet(disease, age):
    disease = disease.strip().lower()

    for _, row in diet_df.iterrows():
        d = str(row["Disease"]).strip().lower()

        if d == disease:
            if int(row["Age_Min"]) <= age <= int(row["Age_Max"]):
                return str(row["Diet_Plan"])

    return "No plan available"