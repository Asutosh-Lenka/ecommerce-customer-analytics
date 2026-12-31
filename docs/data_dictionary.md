# Data Notes

- orders: one row per order (central table)
- customers: one row per customer_id; customer_unique_id identifies the person
- order_items: one row per item in an order
- order_payments: one row per payment entry
- order_reviews: one row per review
- products, sellers: one row each per product and seller
- geolocation: several rows per zip code prefix
- category_translation: Portuguese to English names

## Cautions
- Use customer_unique_id to measure repeat purchases
- Summarise items and payments per order before joining them