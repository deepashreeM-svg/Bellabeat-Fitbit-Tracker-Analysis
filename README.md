# Bellabeat-Fitbit-Tracker-Analysis
Google Data Analytics Capstone Project using MySQL and Power BI

### Project Overview

This project is part of the Google Data Analytics Professional Certificate Capstone. The objective is to analyze Fitbit fitness tracker data to uncover user activity and sleep patterns and provide data-driven recommendations for Bellabeat, a wellness technology company focused on women's health.

Using SQL and Power BI, the project follows the Google Data Analytics Process:

**Ask → Prepare → Process → Analyze → Share → Act**

---

## Business Task

Bellabeat wants to understand how consumers use smart fitness devices and identify opportunities to improve customer engagement, product development, and marketing strategies.

### Key Questions

* How active are Fitbit users on a daily basis?
* Are users meeting recommended fitness goals?
* What are the sleep habits of users?
* Is there a relationship between activity and calories burned?
* What insights can Bellabeat use to improve user engagement?

---

## Dataset

**Source:** Fitbit Fitness Tracker Dataset (Kaggle)

The dataset contains:

* Daily activity records
* Step counts
* Distance traveled
* Calories burned
* Activity intensity levels
* Sleep tracking data

---

## Tools Used

| Tool     | Purpose                                     |
| -------- | ------------------------------------------- |
| MySQL    | Data Cleaning and Analysis                  |
| Power BI | Dashboard Creation and Visualization        |
| Excel    | Data Formatting and Inspection              |
| GitHub   | Project Documentation and Portfolio Hosting |

---

## Project Workflow

### 1. Ask

Defined business objectives and stakeholder requirements.

### 2. Prepare

Collected and reviewed Fitbit fitness tracker datasets.

### 3. Process

* Cleaned data in MySQL
* Standardized date formats
* Removed duplicates
* Validated records

### 4. Analyze

Performed SQL analysis to identify:

* Average daily steps
* Calories burned
* Sleep duration
* Activity intensity patterns
* Step goal achievement rates

### 5. Share

Created interactive Power BI dashboards to visualize:

* Activity Analysis
* Sleep Analysis
* User Performance Metrics

### 6. Act

Developed recommendations for:

* Personalized fitness goals
* Sleep improvement programs
* Activity reminders
* User engagement campaigns

---

## Key Findings

* Users average **6,547 steps per day**, below the recommended 10,000-step target.
* Average sleep duration is **393 minutes (6.6 hours)**.
* Users burn approximately **2,189 calories per day**.
* Sedentary behavior accounts for the majority of daily activity time.
* Only **27.79%** of recorded days met the 10,000-step goal.
* Higher step counts are associated with increased calorie expenditure.

---

## Recommendations

### Personalized Goal Setting

Provide adaptive goals tailored to individual activity levels.

### Sedentary Activity Alerts

Notify users during extended periods of inactivity.

### Sleep Improvement Programs

Offer personalized sleep recommendations and educational content.

### Gamification

Implement badges, challenges, and rewards to increase engagement.

---

## Dashboard Preview

### Activity Analysis

* Total Steps
* Calories Burned
* Average Distance
* Weekday Activity Trends

### Sleep Analysis

* Sleep Duration
* Sleep Categories
* Sleep Trends

### User Performance Analysis

* Top Active Users
* Goal Achievement Rate
* User Comparisons

---

## Repository Structure

```text
Bellabeat-Fitness-Tracker-Analysis/
│
├── Data/
│   ├── dailyActivity_Cleaned.csv
│   ├── sleepDay_Cleaned.csv
│   └── other cleaned datasets
│
├── SQL/
│   └── Bellabeat_SQL_Queries.sql
│
├── PowerBI/
│   └── Bellabeat_Dashboard.pbix
│
├── Report/
│   └── Bellabeat_Capstone_Report.pdf
│
├── Images/
│   ├── Dashboard1.png
│   ├── Dashboard2.png
│   └── Dashboard3.png
│
└── README.md
```

---

## Files Included

| File                          | Description                   |
| ----------------------------- | ----------------------------- |
| Bellabeat_Capstone_Report.pdf | Complete project report       |
| Bellabeat_SQL_Queries.sql     | SQL queries used for analysis |
| Bellabeat_Dashboard.pbix      | Power BI dashboard file       |
| Cleaned CSV Files             | Processed datasets            |
| Dashboard Screenshots         | Visualization previews        |

---

## Author

Deepashree M

M.Sc. Bioinformatics | Data Analytics Enthusiast

Google Data Analytics Capstone Project

