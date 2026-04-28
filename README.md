# Biomedical Wellness Analytics App

A sleek, responsive dashboard built with Python, PySide6, and QML. It tracks daily habits, calculates BMI, provides disease-aware nutrition guidance, and generates smart correlation insights and health reports using an integrated AI coach.

## 🚀 Features

* **Dynamic Dashboard:** Get a quick overview of your daily goal progress (steps, water, sleep) alongside an AI-calculated health score.
* **Health & Wellness Tracking:** Clean alignment and quick-action inputs to log daily calories, movement, hydration, and sleep.
* **BMI & Recovery Analytics:** Real-time body mass index calculation paired with recovery snapshot analytics.
* **Disease-Aware Nutrition:** Select specific health conditions to receive tailored diet recommendations and easily log custom food entries.
* **Interactive Analytics Graph:** Visualize health trends over time with dynamic QML charts and independent palette controls.
* **Automated AI Coach & Reports:** Generates professional, short-form health summaries, correlation insights, and actionable next steps.
* **Custom Theming:** Switch seamlessly between built-in themes including *Sunrise Study*, *Midnight Lab*, *Clinical Light*, and *Forest Bio*.

## 🛠️ Tech Stack

* **Backend:** Python 3
* **Frontend:** QML / Qt Quick
* **Framework:** PySide6 (Qt for Python)
* **Database/Storage:** SQLite (Local Data Persistence)

## 📂 Project Structure

```text
├── main.py                # Main application entry point
├── backend.py             # Python backend logic, database handling, and calculations
├── utils.py               # Helper functions
├── health.db              # SQLite database storing health metrics
├── data/                  # CSV files for diet plans and food calories
├── assets/                # Application icons and images
└── qml/                   # QML UI files
    ├── main.qml           # Main application window
    ├── Dashboard.qml      # Core UI layout and logic
    ├── Sidebar.qml        # Navigation sidebar
    ├── Components/        # Reusable custom QML components
    └── ...
