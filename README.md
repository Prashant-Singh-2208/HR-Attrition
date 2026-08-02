#  HR Employee Attrition Analysis

![Python](https://img.shields.io/badge/Python-3.x-blue?style=flat&logo=python)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-blue?style=flat&logo=postgresql)
![PowerBI](https://img.shields.io/badge/PowerBI-Dashboard-yellow?style=flat&logo=powerbi)
![Pandas](https://img.shields.io/badge/Pandas-Data%20Analysis-green?style=flat)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=flat)

---

##  Project Overview
An end-to-end analysis of **employee attrition** using the IBM HR Analytics dataset. This project identifies key factors driving employee turnover — including income, job satisfaction, overtime, and work-life balance — and presents actionable insights through SQL, Python, and a Power BI dashboard.

---

##  Business Questions Answered
1. What is the overall attrition rate?
2. Which department has highest attrition?
3. How does attrition vary by gender?
4. What is the average monthly income by department?
5. Which job role has the highest attrition?
6. How does business travel affect attrition?
7. What is the average age of employees who left vs stayed?
8. How does marital status relate to attrition?
9. Which education field has the most attrition?
10. Average years at company by department
11. Attrition rate by job satisfaction level
12. Do employees who work overtime leave more?
13. Income comparison — stayed vs left
14. Attrition by work-life balance rating
15. Top 5 job roles by average monthly income

---

##  Dataset
**Source:** [Kaggle — IBM HR Analytics](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)

| Rows | Columns |
|---|---|
| 1,470 | 35 |

**Key Columns:** Age, Attrition, Department, JobRole, MonthlyIncome, JobSatisfaction, OverTime, WorkLifeBalance, YearsAtCompany

---

##  Tools Used
| Tool | Purpose |
|---|---|
| PostgreSQL | 15 SQL queries |
| Python (Pandas) | Data cleaning + EDA |
| Matplotlib + Seaborn | 6 Visualizations |
| Power BI | Interactive 3-page dashboard |

---

##  Visualizations
1. Overall Attrition Rate (Pie Chart)
2. Attrition by Department (Bar Chart)
3. Age Distribution by Attrition (Histogram)
4. Monthly Income vs Attrition (Box Plot)
5. Overtime vs Attrition (Count Plot)
6. Correlation Heatmap of Numeric Features

---

##  Power BI Dashboard

### Page 1 — Attrition Overview 
<img width="1309" height="727" alt="Screenshot 2026-08-02 214156" src="https://github.com/user-attachments/assets/ba1c35de-3f74-4a3b-bcf6-531d78e320ba" />

### Page 2 — Demographics 
<img width="1306" height="717" alt="Screenshot 2026-08-02 214210" src="https://github.com/user-attachments/assets/eb6bcee3-2a48-4f07-93dd-333946dad1e3" />

### Page 3 — Satisfaction & Income 
<img width="1310" height="727" alt="image" src="https://github.com/user-attachments/assets/6373d10c-a35e-4017-8ff7-6cfef930e22f" />


---

##  Key Insights
- Overall attrition rate is **(~16%) — 237 out of 1,470** employees left.
- Sales department has highest attrition count of about **20.62%**.
- Employees working overtime (**~30.52%**) are significantly more likely to leave.  
- **Lower income** employees show higher attrition tendency.
- Single employees about **~25.53%** have higher attrition than married ones about **12.48%**.
- Low job satisfaction (level 1) strongly correlates with attrition as **~22.83%**.

---

##  Project Structure
```
HR-Attrition/
├── data/
│   └── hr_attrition_clean.csv
├── HR_Attrition.ipynb
├── hr_queries.sql
├── HR_Dashboard.pbix
└── README.md
```

---

##  How to Run
1. Clone the repo
2. Install: `pip install pandas matplotlib seaborn jupyter`
3. Run `hr_queries.sql` in PostgreSQL
4. Open `HR_Attrition.ipynb` in Jupyter Notebook
5. Open `HR_Dashboard.pbix` in Power BI Desktop

---

##  Skills Demonstrated
-  PostgreSQL — 15 business queries
-  Python — data cleaning + feature engineering
-  Statistical analysis — correlation, distributions
-  Power BI — interactive HR dashboard
-  Business insight extraction

---

##  Author
**Prashant Singh** 
 M.Sc. Physics | Aspiring Data Analyst
 Varanasi, India |  [GitHub](https://github.com/Prashant-Singh-2208)


