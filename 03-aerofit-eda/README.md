# Aerofit Treadmill - Customer Profiling Analysis

![Python](https://img.shields.io/badge/Python-3.x-blue?style=flat&logo=python)
![Pandas](https://img.shields.io/badge/Pandas-Data_Analysis-green?style=flat&logo=pandas)
![Status](https://img.shields.io/badge/Status-Completed-success)
![License](https://img.shields.io/badge/License-MIT-yellow)

## Project Overview

This project performs **Exploratory Data Analysis (EDA)** and **Customer Profiling** for Aerofit treadmills to identify target audience characteristics for each product, enabling better recommendations to new customers.

> **Business Case Study** from Scaler Data Science & Machine Learning Program

---

## Table of Contents

- [Business Problem](#business-problem)
- [Dataset](#dataset)
- [Product Portfolio](#product-portfolio)
- [Analysis Sections](#analysis-sections)
- [Key Insights](#key-insights)
- [Business Recommendations](#business-recommendations)
- [How to Run](#how-to-run)
- [Project Structure](#project-structure)

---

## Business Problem

The market research team at AeroFit wants to:

- Identify characteristics of target audience for each treadmill type
- Provide better product recommendations to new customers
- Investigate differences across products with respect to customer characteristics
- Create customer profiles using descriptive analytics
- Compute conditional and marginal probabilities for business insights

---

## Dataset

**Source:** Aerofit Store Data (180 customers over 3 months)

| Column | Description |
|--------|-------------|
| `Product` | Treadmill model (KP281, KP481, KP781) |
| `Age` | Customer age in years |
| `Gender` | Male / Female |
| `Education` | Education in years |
| `MaritalStatus` | Single / Partnered |
| `Usage` | Planned usage per week |
| `Fitness` | Self-rated fitness (1-5 scale) |
| `Income` | Annual income in $ |
| `Miles` | Expected miles per week |

---

## Product Portfolio

| Product | Type | Price | Target Segment |
|---------|------|-------|----------------|
| KP281 | Entry-level | $1,500 | Beginners |
| KP481 | Mid-level | $1,750 | Regular users |
| KP781 | Advanced | $2,500 | Fitness enthusiasts |

---

## Analysis Sections

### 1. Data Exploration
- Dataset structure and characteristics
- Data types and missing values check
- Statistical summary

### 2. Outlier Detection
- Boxplots for continuous variables
- Mean vs Median comparison

### 3. Univariate Analysis
- Product distribution
- Gender and marital status distribution
- Histograms for continuous variables

### 4. Bivariate Analysis
- Product vs Gender
- Product vs Marital Status
- Product vs Age, Income, Fitness, Usage, Miles

### 5. Probability Analysis
- Marginal probabilities
- Conditional probabilities (P(Product | Gender))
- Two-way contingency tables

### 6. Correlation Analysis
- Heatmap for numerical variables
- Pairplot by product

### 7. Customer Profiling
- Profile for each product type
- Summary statistics by product

---

## Key Insights

### Product Distribution
- KP281 (entry-level): 44% of sales (80 customers)
- KP481 (mid-level): 33% of sales (60 customers)
- KP781 (advanced): 22% of sales (40 customers)

### Gender Patterns
- KP281 & KP481: Equal male-female split (50-50)
- KP781: Male-dominated (82.5% male, 17.5% female)

### Income Patterns
| Product | Avg Income | Range |
|---------|------------|-------|
| KP281 | $46,418 | $29K - $68K |
| KP481 | $48,974 | $32K - $67K |
| KP781 | $75,442 | $49K - $105K |

### Fitness & Usage
| Product | Avg Fitness | Avg Usage/Week | Avg Miles/Week |
|---------|-------------|----------------|----------------|
| KP281 | 3.0 | 3.1 | 83 |
| KP481 | 2.9 | 3.1 | 88 |
| KP781 | 4.6 | 4.8 | 167 |

---

## Business Recommendations

### For KP281 (Entry-level - $1,500)
- Target beginners and casual fitness users
- Market to both men and women equally
- Focus on customers with income $30K-$50K

### For KP481 (Mid-level - $1,750)
- Target regular fitness enthusiasts
- Market to both genders equally
- Focus on customers with income $35K-$55K

### For KP781 (Advanced - $2,500)
- Target serious fitness enthusiasts and runners
- Focus marketing on male customers (82% of buyers)
- Target high-income customers ($50K-$100K+)
- Create campaigns for female athletes to grow segment

### Marketing Strategies
- Bundle KP281 with fitness guides for beginners
- Offer EMI options for KP781
- Partner with gyms and fitness influencers
- Run couples/family discounts (60% buyers are partnered)

---

## How to Run

### Prerequisites
- Python 3.x
- Jupyter Notebook
- Libraries: pandas, numpy, matplotlib, seaborn

### Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/nageshwar8296-bit/scaler-dsml-case-studies.git
   cd scaler-dsml-case-studies/03-aerofit-eda
   ```

2. **Install dependencies**
   ```bash
   pip install pandas numpy matplotlib seaborn jupyter
   ```

3. **Launch Jupyter Notebook**
   ```bash
   jupyter notebook notebooks/Aerofit_EDA.ipynb
   ```

4. **Run all cells** to reproduce the analysis

---

## Project Structure

```
03-aerofit-eda/
│
├── README.md                    # Project documentation
│
├── notebooks/
│   └── Aerofit_EDA.ipynb        # Main analysis notebook
│
├── data/
│   └── aerofit_treadmill.csv    # Dataset
│
└── docs/                        # Additional documentation
```

---

## Tools & Technologies

- **Python 3.x**
- **Pandas** - Data manipulation
- **NumPy** - Numerical operations
- **Matplotlib** - Visualizations
- **Seaborn** - Statistical plots
- **Jupyter Notebook** - Interactive analysis

---

## License

This project is licensed under the MIT License - see the [LICENSE](../LICENSE) file for details.

---

<p align="center">
  <b>If you found this helpful, please star this repository!</b>
</p>
