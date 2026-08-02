# GOOGLE PLAY STORE ANALYTICS
## Exploratory Data Analysis Report
**Phase 3 of 6:** Data Understanding → Cleaning → EDA → Feature Engineering → SQL → Dashboard  
**Prepared By:** Data Analytics Team  
**Date:** August 2, 2026  
**Version:** 1.0  
**Status:** Final For Internal Review  

---

## Table of Contents
1. Project Overview
2. Dataset Overview
3. Data Quality Assessment
4. Numerical Variable Analysis
5. Categorical Variable Analysis
6. Trend Analysis
7. Correlation Analysis
8. Distribution Analysis
9. Outlier Analysis
10. Key Findings
11. Business Insights
12. Recommendations
13. Limitations
14. Conclusion

---

## 1. Project Overview

The Google Play Store Analytics project is a six-phase analytics engagement designed to convert raw application-store metadata into business intelligence. The workflow progresses from Data Understanding and Data Cleaning through the current phase, Exploratory Data Analysis (EDA), before advancing into Feature Engineering, SQL Analysis, and a final Looker Studio Dashboard. This report documents Phase 3 exclusively[cite: 1].

### Business Objective
The business objective of the wider project is to understand how applications on the Google Play Store perform across category, pricing model, and user engagement dimensions and to translate that understanding into guidance for app positioning, pricing strategy, and portfolio investment decisions[cite: 1].

### Purpose of EDA in This Project
In this phase, the analytics team examined the distribution, spread, and central tendency of the core numerical variables (Rating, Reviews, Installs, Price, and Size), profiled category- and pricing-model-level performance, and surfaced early data-quality signals such as duplicate application records[cite: 1].

### Why EDA Matters Before Downstream Phases
* **SQL Analysis:** A simple `AVG(Installs)` query would be dominated by billion-install outliers[cite: 1]. EDA identifies which variables require log transformation, filtering, or de-duplication logic before they are queried at scale[cite: 1].
* **Dashboard Development:** Findings directly inform design decisions: which metrics need log scales, which categories deserve dedicated views, and which raw fields should be presented as segments or medians rather than misleading averages[cite: 1].
* **Feature Engineering:** Highly right-skewed variables such as Installs, Reviews, and Price are candidates for log transformation[cite: 1]. Near-zero missing-value rates in numerical fields confirm imputation strategies are largely unnecessary for these columns[cite: 1]. The presence of duplicate application entries flags a de-duplication step that should precede feature engineering[cite: 1].

> **Scope Note:** Two datasets were loaded at the start of the notebook: `apps_clean.csv` and `reviews_clean.csv`. Only the Apps dataset was explored in this notebook; the Reviews dataset was loaded but not analyzed further[cite: 1].

---

## 2. Dataset Overview

Two cleaned datasets were loaded at the start of the notebook: `apps_clean.csv` and `reviews_clean.csv`[cite: 1]. Only the Apps dataset was analyzed[cite: 1].

### 2.1 Apps Dataset

| Attribute | Value | Source |
| :--- | :--- | :--- |
| **Total Rows** | 10,356 | SOURCE[cite: 1] |
| **Columns Explicitly Used** | App, Category, Rating, Reviews, Installs, Size, Type, Price | SOURCE[cite: 1] |
| **Total Column Count** | Not available in the provided files (no `.columns`/`.info()` call was executed) | SOURCE[cite: 1] |
| **Data Types** | Not available in the provided files (no `.dtypes` call was executed) | SOURCE[cite: 1] |
| **Memory Usage** | Not available in the provided files (no `memory_usage()` call was executed) | SOURCE[cite: 1] |

**Numerical fields formally profiled:**
* **Rating:** User-assigned star rating (1.0–5.0)[cite: 1].
* **Reviews:** Total count of user reviews[cite: 1].
* **Installs:** Total install count (bucketed by Google Play)[cite: 1].
* **Price:** Listed price in USD[cite: 1].
* **Size:** Application size in megabytes[cite: 1].

**Categorical fields formally profiled:**
* **Category** and **Type** (Free / Paid)[cite: 1].
* *Note:* Content Rating, Genres, Android Version, and Current Version were not present in the notebook analysis[cite: 1].

### 2.2 Reviews Dataset
The Reviews dataset (`reviews_clean.csv`) was loaded into memory (`reviews = pd.read_csv(...)`), but no further inspection, profiling, or visualization was performed[cite: 1]. Consequently, row count, column names, data types, and memory usage for the Reviews dataset are not available in the provided files[cite: 1].

---

## 3. Data Quality Assessment

### 3.1 Missing Values
A null check was run across all five numerical columns:

| Column | Missing Values | Status |
| :--- | :--- | :--- |
| **Rating** | 0 | SOURCE[cite: 1] |
| **Reviews** | 0 | SOURCE[cite: 1] |
| **Installs** | 0 | SOURCE[cite: 1] |
| **Price** | 0 | SOURCE[cite: 1] |
| **Size** | 0 | SOURCE[cite: 1] |

Zero missing values were recorded across all five numerical fields[cite: 1]. Missing-value status for categorical fields (`Category`, `Type`) and unexplored columns is not available[cite: 1].

### 3.2 Duplicate Records
No explicit `.duplicated()` check was executed[cite: 1]. However, repeated application entries surfaced during Top Reviewed and Top Installed rankings[cite: 1]:

| App Name | Occurrences Observed | Reviews (varies per row) |
| :--- | :--- | :--- |
| **Facebook** | 2 | 78,158,306 / 78,128,208[cite: 1] |
| **Instagram** | 3 | 66,577,446 / 66,577,313 / 66,509,917[cite: 1] |
| **WhatsApp Messenger** | 2 | 69,119,316 / 69,109,672[cite: 1] |
| **Messenger – Text and Video Chat for Free** | 2 | 56,646,578 / 56,642,847[cite: 1] |

### 3.3 Invalid Records & Data Consistency
Rating values fall within the range of 1.00–5.00, which is a valid range[cite: 1]. Formal cross-field consistency checks were not performed[cite: 1].

### 3.4 Data Completeness
Based solely on the numerical-field null check, the five profiled numerical variables are 100% complete[cite: 1].

---

## 4. Numerical Variable Analysis

Summary statistics computed across the full 10,356-row Apps dataset[cite: 1]:

| Variable | Mean | Median | Std Dev | Min | Max | Skewness | Kurtosis |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Rating** | 4.20 | 4.30 | 0.49 | 1.00 | 5.00 | -2.03 | 7.06 |
| **Reviews** | 405,930.85 | 1,678.50 | 2,696,906.73 | 0.00 | 78,158,310 | 17.47 | 395.10 |
| **Installs** | 14,158,160.92 | 100,000.00 | 80,243,417.81 | 0.00 | 1,000,000,000 | 10.13 | 112.84 |
| **Price ($)** | 1.03 | 0.00 | 16.28 | 0.00 | 400.00 | 23.32 | 557.44 |
| **Size (MB)** | 20.15 | 12.00 | 21.28 | 0.01 | 100.00 | 1.73 | 2.71 |

### 4.1 Rating
* **Summary statistics:** Mean 4.20, Median 4.30, Std Dev 0.49, range 1.00–5.00[cite: 1].
* **Distribution & Skewness:** Concentrated between 4.0 and 4.6, peaking around 4.3–4.4, with a skewness of -2.03 (left-skewed)[cite: 1]. Kurtosis is 7.06[cite: 1].
* **Outliers:** The ten lowest-rated apps carry a rating of 1.0, each having 5 or fewer reviews and installs between 100 and 1,000[cite: 1].

### 4.2 Reviews
* **Summary statistics:** Mean 405,930.85, Median 1,678.50, Std Dev 2,696,906.73, range 0–78,158,310[cite: 1]. The mean is over 240x the median[cite: 1].
* **Distribution & Skewness:** Skewness of 17.47 (right-skewed) and Kurtosis of 395.10[cite: 1].
* **Outliers:** Facebook leads with 78,158,306 reviews, followed by WhatsApp Messenger (69,119,316) and Instagram (66,577,446)[cite: 1]. Top-reviewed apps are concentrated in Social, Communication, and Game categories[cite: 1].

### 4.3 Installs
* **Summary statistics:** Mean 14,158,160.92, Median 100,000.00, Std Dev 80,243,417.81, range 0–1,000,000,000[cite: 1].
* **Distribution & Skewness:** Skewness of 10.13 (right-skewed) and Kurtosis of 112.84[cite: 1].
* **Install Breakdown:**

| Install Segment | App Count | % of Apps |
| :--- | :--- | :--- |
| **< 10K** | 4,183 | 40.39%[cite: 1] |
| **10K–100K** | 1,603 | 15.48%[cite: 1] |
| **100K–1M** | 2,005 | 19.36%[cite: 1] |
| **1M–10M** | 1,814 | 17.52%[cite: 1] |
| **10M–100M** | 641 | 6.19%[cite: 1] |
| **100M+** | 110 | 1.06%[cite: 1] |

* **Outliers:** Five apps (Facebook, WhatsApp Messenger, Instagram, Messenger, and Subway Surfers) reach 1,000,000,000 installs[cite: 1].

### 4.4 Price
* **Summary statistics (Full catalog):** Mean \$1.03, Median \$0.00, Std Dev \$16.28, range \$0.00–\$400.00[cite: 1].
* **Summary statistics (Paid apps only):** Mean \$13.96, Median \$2.99, Std Dev \$58.41, Min \$0.99, Max \$400.00[cite: 1].
* **Distribution & Skewness:** Highest skewness (23.32) and kurtosis (557.44) in the dataset[cite: 1]. 92.61% of apps are Free (\$0.00)[cite: 1].

### 4.5 Size
* **Summary statistics:** Mean 20.15 MB, Median 12.00 MB, Std Dev 21.28 MB, range 0.01–100.00 MB[cite: 1].
* **Distribution & Skewness:** Skewness of 1.73 and Kurtosis of 2.71[cite: 1].

---

## 5. Categorical Variable Analysis

### 5.1 Category
* **App Count Distribution:** Family (1,943 apps, ~19%) and Game (1,121 apps, ~11%) are the largest categories[cite: 1]. Events (64 apps) and Comics (60 apps) are the smallest[cite: 1].
* **Average Rating by Category:** Ranges from 4.00 (Dating) to 4.45 (Events) across all 33 categories[cite: 1].
* **Total Installs & Reviews:** Game leads total installs (~31.5 billion) and total reviews (~1.42 billion), followed by Communication and Social[cite: 1]. Events, Beauty, Parenting, and Medical show the lowest totals[cite: 1].

### 5.2 Type (Free / Paid)

| Type | Count | % of Catalog |
| :--- | :--- | :--- |
| **Free** | 9,591 | 92.61%[cite: 1] |
| **Paid** | 765 | 7.39%[cite: 1] |

### 5.3 Content Rating, Genres, Android Version, Current Version
Not analyzed in the notebook[cite: 1].

---

## 6. Trend Analysis
Not available in the provided files (no date fields, temporal groupings, or time-series analysis were executed)[cite: 1].

---

## 7. Correlation Analysis

*Note: No Pearson or Spearman correlation coefficients were calculated in the notebook[cite: 1].*

* **Rating vs. Reviews:** Apps with higher review counts cluster consistently around 4.2–4.6 stars, while apps with fewer reviews span from 1.0 to 5.0 stars[cite: 1].
* **Rating vs. Installs:** No direct scatter plot or correlation statistic was computed[cite: 1].
* **Price vs. Rating:** Paid apps average a 4.28 rating versus 4.20 for Free apps[cite: 1]. Ratings remain mostly between 4.0 and 4.7 across price points[cite: 1].
* **Price vs. Installs:** Free apps hold a cumulative install total of ~146.55 billion versus ~69.2 million for Paid apps[cite: 1].
* **Reviews vs. Installs:** The top 5 apps (Facebook, WhatsApp Messenger, Instagram, Messenger, Subway Surfers) lead in both installs and reviews[cite: 1].

---

## 8. Distribution Analysis

### 8.1 Skewness Ranking

| Rank | Variable | Skewness | Direction |
| :--- | :--- | :--- | :--- |
| 1 | **Price** | 23.32 | Right (positive)[cite: 1] |
| 2 | **Reviews** | 17.47 | Right (positive)[cite: 1] |
| 3 | **Installs** | 10.13 | Right (positive)[cite: 1] |
| 4 | **Size** | 1.73 | Right (positive)[cite: 1] |
| 5 | **Rating** | -2.03 | Left (negative)[cite: 1] |

### 8.2 Heavy Tails (Kurtosis)

| Rank | Variable | Kurtosis |
| :--- | :--- | :--- |
| 1 | **Price** | 557.44[cite: 1] |
| 2 | **Reviews** | 395.10[cite: 1] |
| 3 | **Installs** | 112.84[cite: 1] |
| 4 | **Rating** | 7.06[cite: 1] |
| 5 | **Size** | 2.71[cite: 1] |

---

## 9. Outlier Analysis

### 9.1 Major Outliers Identified
* **Installs:** Five apps reached 1,000,000,000 installs (Facebook, WhatsApp Messenger, Instagram, Messenger, Subway Surfers)[cite: 1].
* **Reviews:** Facebook (78,158,306), WhatsApp Messenger (69,119,316), and Instagram (66,577,446)[cite: 1].
* **Price:** Maximum price of \$400.00 versus a \$2.99 median for paid apps[cite: 1].
* **Rating:** 10 apps have 1.0 ratings ($\le$5 reviews), and 10 apps have 5.0 ratings ($<$150 reviews)[cite: 1].
* **Size:** Apps exceeding 80–100 MB[cite: 1].

---

## 10. Key Findings

1. All five numerical fields show zero missing values[cite: 1].
2. High-profile apps (e.g., Facebook, Instagram, WhatsApp) appear multiple times with slightly varying review counts[cite: 1].
3. Mean rating is 4.20 (median 4.30) with a standard deviation of 0.49[cite: 1].
4. Rating skewness is -2.03[cite: 1].
5. Reviews skewness is 17.47; mean (405,930.85) is ~242x the median (1,678.50)[cite: 1].
6. Installs skewness is 10.13; mean (14.16M) is ~142x the median (100,000)[cite: 1].
7. Price skewness is 23.32 and kurtosis is 557.44[cite: 1].
8. 92.61% of apps are Free; 7.39% are Paid[cite: 1].
9. Paid apps average a 4.28 rating vs. 4.20 for Free apps[cite: 1].
10. Paid apps average 11,900.55 reviews vs. 437,359.60 for Free apps[cite: 1].
11. Free apps account for ~146.55 billion installs vs. ~69.2 million for Paid apps[cite: 1].
12. 40.39% of apps have fewer than 10,000 installs; 1.06% exceed 100 million[cite: 1].
13. Facebook, WhatsApp Messenger, Instagram, Messenger, and Subway Surfers each reach 1 billion installs[cite: 1].
14. Family (1,943 apps, ~19%) and Game (1,121 apps, ~11%) are the largest categories by app count[cite: 1].
15. Events (64 apps) and Comics (60 apps) are the smallest categories[cite: 1].
16. Game leads total installs (~31.5B) and total reviews (~1.42B)[cite: 1].
17. Category average ratings range from 4.00 (Dating) to 4.45 (Events)[cite: 1].
18. Paid app prices: minimum \$0.99, median \$2.99, mean \$13.96, maximum \$400.00[cite: 1].
19. Size skewness is 1.73; median is 12 MB[cite: 1].
20. High-review apps cluster between 4.2–4.6 stars; low-review apps span 1.0–5.0 stars[cite: 1].

---

## 11. Business Insights

1. **Averages mislead for skewed metrics:** Reviews, Installs, and Price means are pulled upwards by outliers (100–240x higher than medians)[cite: 1].
2. **Dominance of Free Model:** 92.61% of apps are free and generate the overwhelming majority of installs (~146.55B vs ~69.2M)[cite: 1].
3. **Narrow Rating Band:** Category average ratings vary only between 4.00 and 4.45 across all 33 categories[cite: 1].
4. **Supply Concentration:** Family and Game account for ~30% of total catalog supply[cite: 1].
5. **Rating Extremes in Low-Volume Apps:** Apps with ratings of 1.0 or 5.0 are associated with low review counts ($\le$150)[cite: 1].
6. **Paid Price Clustering:** Paid app prices have a median of \$2.99 compared to a mean of \$13.96[cite: 1].
7. **Free vs. Paid Engagement Disparity:** Free apps average 437,360 reviews vs. 11,901 for paid apps[cite: 1].

---

## 12. Recommendations

| Target Team | Finding | Recommended Action |
| :--- | :--- | :--- |
| **Data / Platform** | Top apps appear as repeated rows with varying review counts[cite: 1]. | Apply a de-duplication step (e.g., retaining latest snapshot per app) prior to aggregation[cite: 1]. |
| **Product / Development** | Ratings for apps with low review counts ($<$100) span 1.0 to 5.0[cite: 1]. | Establish a minimum review threshold before evaluating app ratings as stable quality metrics[cite: 1]. |
| **Business / Marketing** | Paid app pricing median is \$2.99 while the mean is \$13.96 due to outliers[cite: 1]. | Target pricing near the \$2.99 median for typical paid app releases[cite: 1]. |
| **Analytics** | Reviews, Installs, and Price show high positive skewness ($>$10)[cite: 1]. | Apply log transformations and utilize median/percentile metrics for modeling and dashboarding[cite: 1]. |

---

## 13. Limitations

* **Unanalyzed Dataset:** The Reviews dataset (`reviews_clean.csv`) was loaded but not analyzed[cite: 1].
* **Binned Data Constraints:** Installs are recorded in coarse buckets rather than exact numbers[cite: 1].
* **Missing Attributes:** Content Rating, Genres, Android Version, Current Version, and Last Updated were not analyzed[cite: 1].
* **Lack of Temporal/Correlation Tests:** No time-series analysis, correlation matrices (Pearson/Spearman), or formal statistical significance tests were executed in the notebook[cite: 1].

---

## 14. Conclusion

This Exploratory Data Analysis profiled 10,356 records from the Google Play Store Apps dataset across five numerical and two categorical variables[cite: 1]. Numerical fields are 100% complete[cite: 1]. Installs, Reviews, and Price are strongly right-skewed and driven by top outlier applications[cite: 1]. Free applications comprise 92.61% of the market[cite: 1]. Family and Game represent the largest categories by count, while Game dominates total install and review counts[cite: 1]. Future phases should account for data de-duplication, metric skewness, and unanalyzed dataset fields[cite: 1].