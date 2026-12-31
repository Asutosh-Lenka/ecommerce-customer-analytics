# Business Insights

## 1. Sales trend (delivered orders, Jan-Aug 2018 vs Jan-Aug 2017)
- Orders up 140%, revenue up 141% (R$ 29.93 lakh to R$ 72.18 lakh)
- Average order value almost flat (R$ 136), so growth came from order volume
- Peak month: November 2017 (7,289 orders)
- Revenue was lower in Jun-Aug 2018 than in Mar-May 2018
- 2016 excluded from trends because the data is incomplete

**Action to consider:** with growth slowing, study whether existing customers return.

## 2. Customer retention (delivered orders)
- 93,358 unique customers, of which 2,801 (3.00%) ordered more than once
- 2,015 (about 2.2%) bought again on a different day
- Repeat customers contributed 5.51% of revenue
- Limitation: recent customers had less time to return

**Action to consider:** test a second-purchase offer for first-time buyers and measure whether it increases returns.

## 3. Customer segments (RFM)
- High-value one-time buyers: about 38% of customers, 71% of revenue
- New - High Value: 14,479 customers, average spend R$ 267, average recency 92 days
- Older - High Value: 20,727 customers, 42% of revenue, average recency 336 days
- Repeat customers: 2,801, about 5.5% of revenue

**Action to consider:** test a second-purchase offer on New - High Value customers first, keeping a control group without the offer for comparison.

## 4. Cohort retention (first purchases from Jan 2017)
- Monthly retention was below 1% in every cohort and month measured
- About 0.48% of customers bought again in the month after their first purchase
- No clear improvement in newer cohorts
- November 2017 cohort (7,060 customers) had the lowest month-6 retention (0.11%), based on very few returning customers

**Action to consider:** make the second purchase a tracked KPI and test offers soon after the first order.

## 5. Delivery and reviews (95,824 delivered, reviewed orders)
- Average rating: 4.29 on time vs 2.27 late
- Bad reviews (1-2 stars): 9.3% on time vs 62.4% late (about 6.7 times as often)
- Late orders were 6.7% of orders but about 32% of bad reviews
- Chi-square and Mann-Whitney U tests: p < 0.001
- Limitation: this shows a strong link, not proof of cause
- About two-thirds of bad reviews came from on-time orders, so other factors matter

**Action to consider:** find which states have the most late deliveries, review delivery estimates there, and warn customers early about delays.

## 6. Late deliveries by customer state (states with 300+ delivered orders)
- RJ: 12.11% late, about 23% of late orders (1,495), average rating 3.97
- BA: 12.16% late, 396 late orders, average rating 3.93
- SP: most late orders (1,820) but a low late rate (4.49%)
- AL: highest late rate shown (21.41%), but only 85 late orders
- Limitation: state is the customer's location; the cause of delay is not identified

**Action to consider:** investigate RJ first, then BA: compare couriers, seller dispatch times and delivery estimates.

## 7. Early action and bad-review model
- 74% of late orders (4,750 of 6,381) were reviewed before delivery; 75.2% of those reviews were bad
- About 90% of bad reviews on late orders were written before delivery
- Random forest, for reviews on or after delivery day: test ROC-AUC 0.62
- Top 10% risk orders: 23.5% bad reviews vs 8.5% overall, catching 27.7% of bad reviews
- A simple "most delayed first" rule was no better than random on these orders
- Limitation: the model is modest and does not cover reviews written before delivery

**Action to consider:** alert customers before the estimated date is missed; use the model only to prioritise post-delivery follow-up.