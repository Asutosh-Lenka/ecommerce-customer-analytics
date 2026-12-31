# Data Quality Findings

- Total orders: 99,441 (96,478 delivered)
- Duplicate order IDs: 0
- Delivered orders without a delivery date: 8
- Deliveries dated before purchase: 0
- Orders with more than one review: 547
- Products without a category: 610
- Order dates: 2016-09-04 to 2018-10-17

## Rules used in analysis
1. Sales and repeat purchases: delivered orders only
2. Delivery analysis: exclude orders without a delivery date
3. Reviews: keep the latest review per order
4. Missing category: label as "Unknown"
5. Trends: check for incomplete months first
6. Raw tables are not edited