# AI Jobs Impact Analytics

## Project Overview
This project analyzes the impact of Artificial Intelligence (AI) adoption on jobs, salaries, and workforce productivity using real-world, messy survey-style data.  
The goal is to simulate a realistic end-to-end analytics workflow similar to what a data analyst would perform in a professional environment.

---

## Tools & Technologies
- **Python (Pandas, NumPy)** – data cleaning and preparation  
- **MySQL** – analytics table creation and SQL-based insights  
- **SQL** – business-driven analysis  
- **Power BI** – executive dashboards and data visualization  

---

## Dataset Description
The dataset represents employee-level survey data across multiple countries and industries, capturing:
- AI adoption levels
- Job impact outcomes
- Salaries
- Productivity changes
- Experience bands
- AI tools used

The data intentionally includes missing values and inconsistencies to reflect real-world conditions.

---

## Project Workflow
1. **Data Cleaning**
   - Cleaned and standardized raw CSV data using Pandas and NumPy
   - Handled missing values without over-imputation
   - Prepared analytics-ready data for SQL ingestion

2. **SQL Analytics**
   - Loaded cleaned data into MySQL
   - Created a typed analytics table from a raw landing table
   - Wrote business-focused SQL queries to analyze:
     - AI adoption vs salary
     - Job replacement risk by industry
     - Productivity impact by AI tools
     - Experience vs job impact

3. **Power BI Reporting**
   - Built a two-page Power BI report:
     - **Page 1:** Executive overview with KPIs and high-level insights
     - **Page 2:** Deep-dive analysis by experience, AI tools, and geography
   - Created DAX measures for KPIs, percentages, rankings, and time-based analysis
   - Designed interactive slicers for business exploration

---

## Key Insights
- Higher AI adoption is generally associated with higher average salaries
- Job replacement risk varies significantly by industry and experience level
- Productivity gains differ across AI tools and countries
- Senior experience bands show lower automation risk

---

## Files Included
- `data/` – raw and cleaned datasets  
- `notebooks/` – Python data cleaning notebook  
- `sql/` – SQL analytics queries and database dump  
- `powerbi/` – Power BI dashboard and exported visuals  

---

## Dashboard Preview
Executive and analytical views are included as images in the Power BI folder.

---

## Author
**Navin**  
Aspiring Data Analyst | SQL | Python | Power BI  
