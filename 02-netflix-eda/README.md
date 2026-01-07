# Netflix Content Analysis (EDA)

![Python](https://img.shields.io/badge/Python-3.x-blue?style=flat&logo=python)
![Pandas](https://img.shields.io/badge/Pandas-Data_Analysis-green?style=flat&logo=pandas)
![Status](https://img.shields.io/badge/Status-Completed-success)
![License](https://img.shields.io/badge/License-MIT-yellow)

## Project Overview

This project performs an **Exploratory Data Analysis (EDA)** on the Netflix dataset containing **8,807 titles** to uncover insights about content distribution, trends, ratings, and genres on the platform.

> **Business Case Study** from Scaler Data Science & Machine Learning Program

---

## Table of Contents

- [Business Problem](#-business-problem)
- [Dataset](#-dataset)
- [Analysis Sections](#-analysis-sections)
- [Key Insights](#-key-insights)
- [Visualizations](#-visualizations)
- [How to Run](#-how-to-run)
- [Project Structure](#-project-structure)

---

## Business Problem

As a data analyst, the objective was to analyze Netflix's content library to:

- Understand the distribution of Movies vs TV Shows
- Identify content growth trends over time
- Analyze release year patterns
- Discover top directors and actors
- Examine content rating distributions
- Explore popular genres

---

## Dataset

**Source:** [Kaggle - Netflix Movies and TV Shows](https://www.kaggle.com/datasets/shivamb/netflix-shows)

The dataset contains **8,807 titles** with **12 attributes**:

| Column | Description |
|--------|-------------|
| `show_id` | Unique identifier |
| `type` | Movie or TV Show |
| `title` | Title of the content |
| `director` | Director name |
| `cast` | Cast members |
| `country` | Country of production |
| `date_added` | Date added to Netflix |
| `release_year` | Year of release |
| `rating` | Content rating (TV-MA, PG-13, etc.) |
| `duration` | Duration (minutes/seasons) |
| `listed_in` | Genres/Categories |
| `description` | Brief description |

---

## Analysis Sections

### 1. Data Cleaning & Preparation
- Missing values identification and handling
- Data type conversions
- Duplicate removal

### 2. Content Type Distribution
- Movies vs TV Shows comparison
- Content type visualization

### 3. Content Growth Over Time
- Year-wise content addition trends
- Monthly patterns analysis

### 4. Release Year Analysis
- Distribution of content by release year
- Historical content trends

### 5. Top Contributors
- Top 10 directors analysis
- Top 10 actors analysis

### 6. Rating Analysis
- Content rating distribution
- Age-appropriate content breakdown

### 7. Genre Analysis
- Popular genres identification
- Genre distribution visualization

---

## Key Insights

### Content Distribution
- **Movies dominate:** 6,131 movies (70%) vs 2,676 TV shows (30%)
- Netflix focuses more on movie content than series

### Growth Trends
- **Peak year:** 2019 with 2,016 titles added
- **Growth surge:** Significant increase from 2016 onwards
- **COVID impact:** Decline in 2020-2021 due to pandemic

### Content Ratings
| Rating | Count | Description |
|--------|-------|-------------|
| TV-MA | 3,207 | Mature audiences |
| TV-14 | 2,160 | Ages 14+ |
| TV-PG | 863 | Parental guidance |
| R | 799 | Restricted |

### Top Genres
| Rank | Genre | Count |
|------|-------|-------|
| 1 | International Movies | 2,752 |
| 2 | Dramas | 2,427 |
| 3 | Comedies | 1,674 |
| 4 | International TV Shows | 1,351 |
| 5 | Documentaries | 869 |

### Top Contributors
- **Top Director:** Rajiv Chilaka (19 titles)
- **Top Actor:** Anupam Kher (43 appearances)

---

## Visualizations

The notebook includes visualizations for:
- Content type distribution (Bar plot)
- Content added over time (Line plot)
- Release year distribution (Histogram with KDE)
- Top 10 genres (Bar plot)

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
   cd scaler-dsml-case-studies/02-netflix-eda
   ```

2. **Install dependencies**
   ```bash
   pip install pandas numpy matplotlib seaborn jupyter
   ```

3. **Download the dataset** from Kaggle and place it in the notebooks folder

4. **Launch Jupyter Notebook**
   ```bash
   jupyter notebook notebooks/Netflix_EDA.ipynb
   ```

5. **Run all cells** sequentially to reproduce the analysis

---

## Project Structure

```
02-netflix-eda/
│
├── README.md                    # Project documentation
│
├── notebooks/
│   └── Netflix_EDA.ipynb        # Main analysis notebook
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
