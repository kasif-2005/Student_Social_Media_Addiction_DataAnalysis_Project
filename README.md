# Student_Social_Media_Addiction_DataAnalysis_Project
# 📊 Social Media Usage & Student Well-Being — SQL Analysis

This repository presents a structured SQL-based analysis exploring how **social media usage** impacts **students' academic performance**, **mental health**, **sleep**, and **social dynamics**. All queries operate on a custom SQL table named `addiction`, which captures multidimensional behavioral and demographic information.

---

## 📁 Dataset Structure

**Table:** `addiction`

Key fields include:

* **Demographics**: `Student_ID`, `Age`, `Gender`, `Academic_Level`, `Country`
* **Social Media Behavior**: `Avg_Daily_Usage_Hours`, `Most_Used_Platform`, `Addicted_Score`, `Conflicts_Over_Social_Media`
* **Health Metrics**: `Sleep_Hours_Per_Night`, `Mental_Health_Score`
* **Academic/Social Indicators**: `Affects_Academic_Performance`, `Relationship_Status`

This schema supports multifactor analysis across usage, well-being, and academic dimensions.

---

## 🎯 Research Questions Addressed

The SQL analysis investigates the following domains:

### **1. Social Media Usage Patterns**

* Average daily usage overall and by gender, country, academic level
* Platform popularity distribution
* Usage differences across relationship statuses
* Proportion of students using social media more than 5 hours/day
* Cross-country usage variation

### **2. Academic Performance**

* Relationship between usage hours and academic impact
* Platform-specific performance differences
* Academic level vs. addiction score patterns

### **3. Mental Health & Sleep**

* Correlation between sleep duration and mental health
* Mental health differences by addiction levels, relationship status, and country
* Identifying students with **high addiction** and **low mental health**
* Sleep duration comparisons across academic levels

### **4. Social Interactions & Conflict**

* Conflicts over social media by platform
* Usage vs. conflict correlation
* Whether higher conflicts correlate with higher addiction

### **5. Cross-Factor Behavioral Insights**

* Joint influence of mental health and sleep on addiction
* Whether lower sleep hours align with higher addiction
* Gender-based addiction/usage differences
* Country-based behavioral differences

---

## 🗂️ SQL Modules Included

This repository organizes SQL scripts into thematic sections:

### **A. Basic Dataset Exploration**

* Student counts
* Age distribution
* Gender breakdown
* Academic level counts
* Unique country listing

### **B. Social Media Usage Analysis**

* Average usage calculations
* Platform distribution
* Usage by demographic groups
* Usage vs. academic performance assessment

### **C. Health & Lifestyle Insights**

* Sleep hour averages
* Mental health correlations
* Addiction score interactions
* Low-sleep student identification

### **D. Academic & Social Impact**

* Conflicts vs. usage correlation
* Platform-specific conflict levels
* Academic performance vs. addiction
* High-risk (high addiction + low mental health) student detection

---

## 🧭 Purpose of This Project

This SQL-based analysis demonstrates how structured queries can support:

* **Descriptive analytics**
* **Behavioral and psychological insight generation**
* **Academic performance modeling**
* **Exploratory, correlation-based analysis**

It is intended as a resource for:

* Data analytics students
* Behavioral science researchers
* SQL practice and demonstration
* Social media impact exploration projects

---

## ✅ Next Steps (Optional Enhancements)

You may augment this repository with:

* Visualization notebooks (Python/Matplotlib)
* ERD diagrams of the schema
* Dashboard tools (Metabase/Power BI/Tableau)
* Additional statistical modeling

---

**Author:** *[MD Kasif Ansari]*
