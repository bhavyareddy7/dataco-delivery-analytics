# DataCo Supply Chain: Late Delivery Analysis

**Live dashboard:** https://bhavyareddy7.github.io/dataco-delivery-analytics/

## Business question
Which shipping modes, markets and months have the highest late-delivery rate?

## Key finding
57.3% of orders shipped late (36,048 of 62,897). Shipping mode is the main driver. Market and month make little difference.

| Shipping mode | Scheduled days | Actual days | Late rate |
|---|---|---|---|
| First Class | 1 | 2 | 100% |
| Second Class | 2 | 4 | 80% |
| Same Day | 0 | 0.48 | 48% |
| Standard Class | 4 | 3.99 | 39.9% |

Every First Class order was scheduled for 1 day and took 2. This points to an unrealistic schedule rather than slow delivery, but the data cannot prove the cause. Late rates by market (56.6% to 57.7%) and by month (about 55% to 60%) are close to the overall rate.

![Dashboard](dashboard1.png)
![Dashboard 2](dashboard2.png)

## Data
- Dataset: DataCo Smart Supply Chain for Big Data Analysis
- Authors: Fabian Constante, Fernando Silva, António Pereira
- Source: https://data.mendeley.com/datasets/8gx2fvg2k6/5 (also on Kaggle)
- License: see the Mendeley page
- Raw file: 180,519 rows, 53 columns (one row per order item)
- The data may be simulated, so findings apply to this dataset only.

## Cleaning steps
1. Read the file as ISO-8859-1 and checked missing values (0 duplicate rows).
2. Converted the order and shipping dates from text to dates.
3. Dropped empty columns (Product Description, Order Zipcode) and personal columns (email, password, first name, last name, street).
4. Added delay_days = actual shipping days minus scheduled days.
5. Added is_late = 1 when delay_days > 0.
6. Removed canceled orders (Delivery Status = "Shipping canceled") because their shipping days do not describe a completed delivery. This removed 7,754 order items.
7. Counted distinct Order Id, since one order can have several items. Final analysis: 172,765 order items, 62,897 orders.

## Definition of late
Late means actual shipping days are greater than scheduled shipping days. After removing canceled orders, this matches the dataset's Late_delivery_risk column on every row.

## Method
- Python: inspection and cleaning
- MySQL 8: 6 queries in the `sql` folder (GROUP BY, CASE, CTE, window function)
- Dashboard: interactive HTML with filters for year, market and shipping mode

## Limitations
- One dataset, possibly simulated.
- 2018 has only January.
- The First Class and Standard Class KPI cards ignore the shipping-mode filter.
- Findings describe patterns, not proven causes.

## Files
- `sql/`: the 6 queries
- `index.html`: the dashboard
- `dashboard1.png`, `dashboard2.png`: screenshots
