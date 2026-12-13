# E-Commerce Customer Cohort Retention + RFM Analysis

## Business Question
Which customers are most valuable, which are at risk of churning, and how does retention change over time?

## Data
UCI Online Retail II (2009-2011): 1,067,371 rows.
After cleaning: 805,549 rows and 5,878 customers.
Dropped: 243,007 with no Customer ID, 18,744 cancelled invoices, 71 with Quantity/Price <= 0.
Data is not included because of its size. Download "Online Retail II UCI" from Kaggle.

## Methods
- Cohort retention by first-purchase month (Python, Pandas, Seaborn)
- RFM scoring with quintiles, 7 customer segments
- Churn risk: Can't Lose Them + At Risk with no purchase in 90+ days

## Key Findings
- Champions are 25.2% of customers but drive 69.3% of revenue.
- Champions + Loyal = 46% of customers and 83.7% of revenue.
- Month-1 retention ranges from about 14% to 38% across cohorts, with the first cohort (Dec 2009) at 35%.
- 824 customers are at risk, with about £1.63M of past revenue at stake.

## Chart
![Cohort heatmap](cohort_heatmap.png)
![Revenue by segment](revenue_by_segment.png)

## Recommendations
1. Win-back campaign for 824 at-risk customers (£1.63M at stake), starting with the top 50 by spend.
2. Personal outreach to Can't Lose Them customers, not mass offers.
3. Reward Champions with early access and loyalty perks.
4. Move Loyal customers toward Champions with upsell and bundles.
5. Send a follow-up offer within 30 days to improve month-1 retention.

## Files
- notebooks/cohort_rfm_analysis.ipynb
- sql/rfm_analysis.sql (RFM with CTEs and NTILE)
- sql/cohort_retention.sql (cohort retention with CTEs)
- churn_risk_list.csv (824 customers to win back)
  
## How to Run
Open the notebook in Colab, upload online_retail_II.xlsx, and run all cells.
