# 🎯 Target Brazil E-Commerce Analysis (SQL)

![SQL](https://img.shields.io/badge/SQL-MySQL-blue?style=flat&logo=mysql)
![Status](https://img.shields.io/badge/Status-Completed-success)
![License](https://img.shields.io/badge/License-MIT-yellow)

## 📋 Project Overview

This project analyzes **100,000+ orders** from Target's e-commerce operations in Brazil (2016-2018) using SQL to extract actionable business insights. The analysis covers order trends, customer behavior, payment patterns, delivery performance, and regional economics.

> 🏆 **Business Case Study** from Scaler Data Science & Machine Learning Program

---

## 🗂️ Table of Contents

- [Business Problem](#-business-problem)
- [Dataset](#-dataset)
- [Analysis Sections](#-analysis-sections)
- [Key Insights](#-key-insights)
- [Recommendations](#-recommendations)
- [SQL Queries](#-sql-queries)
- [How to Run](#-how-to-run)
- [Repository Structure](#-repository-structure)

---

## 🎯 Business Problem

As a data analyst at Target, the objective was to analyze Brazilian e-commerce data to:

- Understand order trends and seasonality
- Identify customer distribution patterns
- Analyze economic impact through order values and freight costs
- Evaluate delivery performance across states
- Examine payment behavior and preferences

---

## 📊 Dataset

**Source:** [Google Drive Dataset](https://drive.google.com/drive/folders/1TGEc66YKbD443nslRi1bWgVd238gJCnb)

The dataset comprises **8 interconnected tables**:

| Table | Description | Key Columns |
|-------|-------------|-------------|
| `customers` | Customer information | customer_id, city, state |
| `orders` | Order details & timestamps | order_id, status, timestamps |
| `order_items` | Products in each order | price, freight_value |
| `payments` | Payment information | payment_type, installments, value |
| `products` | Product attributes | category, dimensions, weight |
| `sellers` | Seller information | seller_id, location |
| `reviews` | Customer reviews | review_score, comments |
| `geolocation` | Geographic coordinates | lat, lng, zip_code |

### Database Schema

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  customers  │────▶│   orders    │◀────│  payments   │
└─────────────┘     └──────┬──────┘     └─────────────┘
                          │
                          ▼
                   ┌─────────────┐     ┌─────────────┐
                   │ order_items │────▶│  products   │
                   └──────┬──────┘     └─────────────┘
                          │
                          ▼
                   ┌─────────────┐
                   │   sellers   │
                   └─────────────┘
```

---

## 📈 Analysis Sections

### 1️⃣ Initial Data Exploration
- Data types verification
- Order timeline identification (2016-2018)
- Geographic coverage analysis

### 2️⃣ In-Depth Exploration
- Year-over-year order growth trends
- Monthly seasonality patterns
- Time-of-day ordering behavior (Dawn/Morning/Afternoon/Night)

### 3️⃣ E-Commerce Evolution
- Month-on-month state-wise order distribution
- Customer geographic distribution

### 4️⃣ Economic Impact Analysis
- YoY cost increase (2017 vs 2018, Jan-Aug)
- State-wise order value statistics
- Freight cost analysis by region

### 5️⃣ Delivery Performance
- Delivery time calculations
- Estimated vs actual delivery comparison
- Top/bottom 5 states by freight value
- Top/bottom 5 states by delivery speed

### 6️⃣ Payment Analysis
- Monthly payment type distribution
- Installment pattern analysis

---

## 💡 Key Insights

### 📈 Growth & Trends
- **November 2017** had the highest orders (7,544) - Black Friday effect
- **Peak ordering hours:** Afternoon (38,135 orders) followed by Night (32,405)
- Strong YoY growth: **65.33% increase** in Jan 2018 vs previous period

### 🗺️ Geographic Patterns
- **São Paulo (SP)** dominates with **41,746 customers** (highest)
- **Rio de Janeiro (RJ):** 12,852 customers
- **Minas Gerais (MG):** 11,635 customers
- Southeast region accounts for majority of transactions

### 💰 Economic Findings
- **SP has lowest freight:** R$15.15 average (proximity to distribution centers)
- **RR has highest freight:** R$42.98 (remote Northern state)
- Single payments dominate (52,546 orders), but installments are popular

### 🚚 Delivery Performance
- **Fastest delivery:** São Paulo (8.3 days average)
- **Slowest states:** Northern regions (RR, AC, RO)
- Most deliveries arrive **earlier than estimated** (negative diff values)

---

## 🎬 Recommendations

1. **Expand logistics infrastructure** in Northern Brazil to reduce freight costs and delivery times

2. **Leverage afternoon peak hours** for promotional campaigns and flash sales

3. **Capitalize on November seasonality** with targeted Black Friday strategies

4. **Incentivize alternative payment methods** to reduce credit card processing fees

5. **Focus seller acquisition** in underserved states to improve delivery efficiency

6. **Implement regional pricing strategies** based on freight cost analysis

---

## 📜 SQL Queries

All SQL queries are organized in the [`sql/`](./sql) folder:

| File | Analysis Section |
|------|------------------|
| `01_data_exploration.sql` | Initial data structure & characteristics |
| `02_indepth_analysis.sql` | Trends, seasonality, time analysis |
| `03_ecommerce_evolution.sql` | State-wise order evolution |
| `04_economic_impact.sql` | Cost, price, and freight analysis |
| `05_delivery_analysis.sql` | Delivery time and performance |
| `06_payment_analysis.sql` | Payment types and installments |

---

## 🚀 How to Run

### Prerequisites
- MySQL database installed
- Dataset loaded into your database

### Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/target-sql-analysis.git
   cd target-sql-analysis
   ```

2. **Load the dataset** from the Google Drive link into your database

3. **Execute SQL queries** in order from the `sql/` folder

4. **Review results** and compare with insights documented

---

## 📁 Project Structure

```
01-target-sql/
│
├── README.md                    # Project documentation
│
├── sql/                         # SQL query files
│   ├── 01_data_exploration.sql
│   ├── 02_indepth_analysis.sql
│   ├── 03_ecommerce_evolution.sql
│   ├── 04_economic_impact.sql
│   ├── 05_delivery_analysis.sql
│   └── 06_payment_analysis.sql
│
└── docs/                        # Additional documentation
    ├── problem_statement.md     # Original problem statement
    └── insights_report.md       # Detailed insights & recommendations
```

---

## 🛠️ Tools & Technologies

- **SQL** (MySQL)
- **Google Sheets** for data exploration
- **Draw.io** for schema visualization

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- **Scaler** for providing this comprehensive business case
- **Target Corporation** dataset (simulated for educational purposes)

---

<p align="center">
  <b>⭐ If you found this helpful, please star this repository! ⭐</b>
</p>

---

*Made with ❤️ by [Nageshwar](https://github.com/YOUR_USERNAME)*
