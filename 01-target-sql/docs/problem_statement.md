# Problem Statement

## Business Context

Target is a globally renowned brand and a prominent retailer in the United States. Target makes itself a preferred shopping destination by offering outstanding value, inspiration, innovation and an exceptional guest experience that no other retailer can deliver.

This particular business case focuses on the operations of Target in Brazil and provides insightful information about **100,000 orders** placed between **2016 and 2018**. The dataset offers a comprehensive view of various dimensions including:

- Order status
- Price and payment details
- Freight performance
- Customer location
- Product attributes
- Customer reviews

---

## Objective

As a data analyst at Target, analyze the given dataset to extract valuable insights and provide actionable recommendations.

---

## Dataset Description

### Tables Overview

| Table | Description |
|-------|-------------|
| customers.csv | Customer demographics and location |
| sellers.csv | Seller information and location |
| order_items.csv | Order line items with pricing |
| geolocation.csv | Geographic coordinates |
| payments.csv | Payment details |
| reviews.csv | Customer reviews |
| orders.csv | Order metadata and timestamps |
| products.csv | Product attributes |

### Detailed Schema

#### customers.csv
| Column | Description |
|--------|-------------|
| customer_id | ID of the consumer who made the purchase |
| customer_unique_id | Unique ID of the consumer |
| customer_zip_code_prefix | Zip Code of consumer's location |
| customer_city | Name of the City from where order is made |
| customer_state | State Code (e.g., são paulo → SP) |

#### sellers.csv
| Column | Description |
|--------|-------------|
| seller_id | Unique ID of the seller registered |
| seller_zip_code_prefix | Zip Code of the seller's location |
| seller_city | Name of the City of the seller |
| seller_state | State Code |

#### order_items.csv
| Column | Description |
|--------|-------------|
| order_id | Unique ID of order |
| order_item_id | Unique ID for each item in the order |
| product_id | Unique ID for each product |
| seller_id | Unique ID of the seller |
| shipping_limit_date | Date before which product must be shipped |
| price | Actual price of the products ordered |
| freight_value | Delivery price rate |

#### geolocation.csv
| Column | Description |
|--------|-------------|
| geolocation_zip_code_prefix | First 5 digits of Zip Code |
| geolocation_lat | Latitude |
| geolocation_lng | Longitude |
| geolocation_city | City |
| geolocation_state | State |

#### payments.csv
| Column | Description |
|--------|-------------|
| order_id | Unique ID of order |
| payment_sequential | Sequence of payments (for EMI) |
| payment_type | Mode of payment (e.g., Credit Card) |
| payment_installments | Number of installments |
| payment_value | Total amount paid |

#### orders.csv
| Column | Description |
|--------|-------------|
| order_id | Unique ID of order |
| customer_id | ID of the consumer |
| order_status | Status (delivered, shipped, etc.) |
| order_purchase_timestamp | Timestamp of purchase |
| order_delivered_carrier_date | Carrier delivery date |
| order_delivered_customer_date | Customer delivery date |
| order_estimated_delivery_date | Estimated delivery date |

#### reviews.csv
| Column | Description |
|--------|-------------|
| review_id | ID of the review |
| order_id | Unique ID of order |
| review_score | Score on scale of 1-5 |
| review_comment_title | Title of review |
| review_comment_message | Review comments |
| review_creation_date | Review creation timestamp |
| review_answer_timestamp | Review answer timestamp |

#### products.csv
| Column | Description |
|--------|-------------|
| product_id | Unique identifier |
| product_category_name | Category name |
| product_name_lenght | Length of product name string |
| product_description_lenght | Length of description |
| product_photos_qty | Number of photos |
| product_weight_g | Weight in grams |
| product_length_cm | Length in cm |
| product_height_cm | Height in cm |
| product_width_cm | Width in cm |

---

## Analysis Requirements

### 1. Initial Exploration (15 points)
- Data type of all columns in "customers" table
- Get the time range of orders
- Count Cities & States of customers

### 2. In-depth Exploration (15 points)
- Growing trend in orders over years
- Monthly seasonality patterns
- Time of day analysis:
  - 0-6 hrs: Dawn
  - 7-12 hrs: Mornings
  - 13-18 hrs: Afternoon
  - 19-23 hrs: Night

### 3. E-commerce Evolution (10 points)
- Month on month orders by state
- Customer distribution across states

### 4. Economic Impact (20 points)
- % increase in order costs (2017 vs 2018, Jan-Aug)
- Total & Average order price by state
- Total & Average freight by state

### 5. Delivery Analysis (20 points)
- Delivery time calculation:
  ```
  time_to_deliver = order_delivered_customer_date - order_purchase_timestamp
  diff_estimated_delivery = order_delivered_customer_date - order_estimated_delivery_date
  ```
- Top/Bottom 5 states by average freight
- Top/Bottom 5 states by average delivery time
- Top 5 states with fastest delivery vs estimate

### 6. Payment Analysis (10 points)
- Month on month orders by payment type
- Orders by payment installments

---

## Evaluation Criteria

| Section | Points |
|---------|--------|
| Initial Exploration | 15 |
| In-depth Exploration | 15 |
| E-commerce Evolution | 10 |
| Economic Impact | 20 |
| Delivery Analysis | 20 |
| Payment Analysis | 10 |
| Insights & Recommendations | 10 |
| **Total** | **100** |
