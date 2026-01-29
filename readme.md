# API-Driven Parliamentary Data Analytics & Insight Generation Pipeline

## 📌 Project Overview

## 📂 Project Directory Structure

Below is the high-level project structure, designed to clearly separate data ingestion, analysis, SQL logic, and visualization layers:

```
├── Analysis_SQL/
│   ├── Analytics Requirement_file.sql        # document for Data-insights question 
│   └── insights_extraction.sql     # KPI and insight-focused SQL logic
│
├── Dashboard/
│   ├── powerbi_dashboard.pbix      # Power BI dashboard for executive reporting
│   └── Dashboard png          
│
├── data/
│
├── EDA/
│   ├── exploratory_analysis.ipynb  # Jupyter notebooks for EDA
│   └── data_quality_checks.ipynb   # Missing values, outliers, and validation checks
│
├── logs/
│   └── ingestion_logs.log          # Logs for API ingestion and JSON parsing errors
│
├── loksabha_attendance.ipynb        # Main pipeline: API ingestion → cleaning → DB 
├── README.md                        # Project documentation
└── requirements.txt                # Python dependencies
```

This structure follows industry best practices, enabling scalability, maintainability, and clear ownership across different stages of the analytics pipeline.

---

This project demonstrates a complete **end-to-end data analytics workflow**, starting from raw data extraction via APIs and culminating in business-ready insights and executive-level visualizations. The objective is to design a scalable analytics pipeline that converts unstructured API data into structured, queryable datasets and meaningful dashboards for decision-makers.

The project closely follows real-world analytics practices, combining **data engineering**, **exploratory analysis**, **SQL-based analytics**, and **business intelligence visualization**.

---

## 🏗️ Architecture & Workflow

1. **Data Extraction (API Layer)**
2. **Data Cleaning & Transformation (Python)**
3. **Exploratory Data Analysis (EDA)**
4. **Relational Modeling & Database Ingestion**
5. **SQL Analytics Based on Business Requirements**
6. **Visualization & Reporting (Power BI )**

---

## 🔹 Data Extraction

* Data is sourced from external **REST APIs**.
* API responses are received in **JSON format**, including nested objects and arrays.
* API handling includes:

  * Request validation
  * Error handling
  * Response normalization

**Key Output:** Raw JSON datasets ready for transformation.

---

## 🔹 Data Cleaning & Transformation

Data cleaning and preprocessing are performed using Python to ensure consistency, accuracy, and analytical usability.

### Libraries Used

* `pandas` – data manipulation and transformation
* `numpy` – numerical operations
* `requests` – API communication
* `json` – parsing JSON responses
* `sqlalchemy` – database connectivity and ingestion

### Transformation Steps

* Handling missing and inconsistent values
* Standardizing column names and data types
* Sorting and filtering records based on analytical needs
* Flattening nested JSON structures into tabular format

**Key Output:** Clean, structured DataFrames ready for analysis and database storage.

---

## 🔹 Exploratory Data Analysis (EDA)

EDA is conducted in **Jupyter Notebook** to understand data behavior and identify meaningful patterns.

### EDA Focus Areas

* Distribution analysis
* Trend identification
* Outlier detection
* Data completeness and quality checks

EDA findings help refine analytical questions and guide SQL-based insights.

---

## 🔹 Database Design & Ingestion

* Cleaned datasets are converted into **relational tables**.
* Data is ingested into a database to support scalability and repeatable analytics.
* Schema design follows analytical best practices:

  * Fact and dimension-style tables where applicable
  * Optimized data types
  * Consistent primary and foreign keys

This database serves as the **single source of truth** for downstream analysis and reporting.

---

## 🔹 SQL Analytics

SQL queries are written based on an **analytics requirements document**, focusing on insights required by management and stakeholders.

### Analytics Scope

* KPI calculations
* Trend and performance analysis
* Aggregations and segmentation
* Business-rule-driven metrics

SQL logic is designed to be:

* Readable
* Optimized
* Reusable for reporting and visualization layers

---

## 🔹 Visualization & Reporting

* Final analytical tables are connected to **Power BI / Excel**.
* Dashboards are designed for **executive and board-level consumption**.

### Visualization Goals

* Clear storytelling with data
* High-level KPIs with drill-down capability
* Clean and minimal design focused on decision-making

---

## 🔹 Key Challenges in JSON Parsing & Data Handling

Working with real-world API data introduced several non-trivial challenges, particularly around JSON parsing and data normalization. Addressing these issues was critical to building a reliable and analysis-ready dataset.

### 1️⃣ Empty Lists (`[]`)

* Certain API responses returned empty arrays for fields that were expected to contain nested records.
* These cases required conditional handling during normalization to avoid row loss or schema inconsistencies.
* Logic was implemented to safely explode lists only when data was present, while preserving parent-level records.

### 2️⃣ Missing Keys Inside JSON Objects

* Not all JSON objects contained a consistent set of keys across responses.
* Missing attributes led to potential schema drift during parsing.
* Defensive parsing techniques were applied using default values and key existence checks to ensure stable DataFrame creation.

### 3️⃣ Mixed Date Formats

* Date fields appeared in multiple formats (e.g., `YYYY/MM/DD` and `YYYY-MM-DD`).
* This caused parsing errors and inconsistencies during time-based analysis.
* Dates were standardized using controlled parsing logic and explicit format handling before database ingestion.

### 4️⃣ Duplicate Semantic Columns After Normalization

* During JSON flattening and explosion, multiple columns representing the same semantic meaning were generated (e.g., multiple `dateOfAttendance` fields from different nesting levels).
* These duplicates were identified, reconciled, and consolidated into single authoritative columns to avoid analytical ambiguity.

### 5️⃣ Malformed / Invalid JSON Values

* Some API responses contained partially malformed or invalid JSON segments.
* Error-tolerant parsing strategies were applied to prevent pipeline failures.
* Invalid records were isolated and logged, ensuring the main ingestion process remained resilient and repeatable.

These challenges closely mirror real production-grade data ingestion scenarios and significantly strengthened the robustness of the overall analytics pipeline.

---

## 🛠️ Tools & Technologies

* **Python** (pandas, numpy, requests, sqlalchemy)
* **Jupyter Notebook**
* **SQL** (PostgreSQL / relational database)
* **Power BI / Excel**
* **APIs & JSON**

---

## 🎯 Key Learnings & Outcomes

* Built a scalable analytics pipeline from raw API data
* Strengthened data cleaning and transformation skills
* Applied SQL for real-world business analytics
* Designed data models optimized for visualization
* Delivered insights in a format suitable for executive decision-making

---

## 📈 Future Enhancements

* Automation of API ingestion pipelines
* Incremental data loading strategies
* Advanced statistical analysis
* Performance optimization using indexing and partitioning
* Enhanced dashboard interactivity

