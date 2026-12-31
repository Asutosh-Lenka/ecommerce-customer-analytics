# E-commerce Customer Retention and Delivery Analytics

## Business problem
Only 3.00% of customers ordered more than once. Where is the business losing them, and what should it try first?

## Data
[Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), 2016-2018, about 100,000 orders. License: CC BY-NC-SA 4.0.

## Tools
SQL Server, Python (Pandas, SciPy, scikit-learn), Excel, Power BI

## Key findings
- Revenue grew 141% (Jan-Aug 2018 vs Jan-Aug 2017)
- High-value one-time buyers: about 38% of customers, 71% of revenue
- Bad reviews: 62.4% on late orders vs 9.3% on time
- 74% of reviewed late orders were reviewed before delivery

Full details: [insights](reports/insights.md) and [recommendations](reports/recommendations.md)

## Dashboard
![Overview](images/overview.png)
![Customers](images/customers.png)
![Delivery and Reviews](images/delivery.png)

## Project structure
- `sql/`: database, data quality, KPIs, RFM and cohort queries
- `notebooks/`: data loading, statistical tests, model
- `excel/`: KPI summary
- `powerbi/`: dashboard
- `docs/`: problem statement and data notes

## How to run
1. Download the dataset into `data/raw`
2. Run `sql/01_create_database.sql`
3. Run `notebooks/01_load_data.ipynb` (set your folder path and server name)
4. Run the remaining SQL files in order, then the other notebooks

## Limitations
No profit, traffic or return data. Findings show links, not proven causes. The model is modest (ROC-AUC 0.62).