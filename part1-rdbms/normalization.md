\## Anomaly Analysis

Insert Anomaly

Example: To add a new product into the system, you must also create a full order row including relevant information for all other columns. To add a new product\_id, order\_id, customer\_id, category, etc. must also be filled



Update Anomaly

Example: Multiple rows with repeated customer details entered. Rows 4, 6, 10 (C006 - Neha Gupta). If the customer updates any of their details (Name, email), it must be updated in every occurrence of their customer ID to avoid inconsistency in data.



Delete Anomaly

Example: If a row with a unique order (unique product\_id) is deleted, all information related to that specific product is also lost, whereas the product\_id should exist regardless of any order getting deleted



\## Normalization Justification

Keeping everything in one table looks simple, but it can break very quickly. In this dataset, the same customer (for example Neha Gupta, C006) appears in multiple rows. If her email/name changes, every row MUST be updated. And if even a single row is missed/not updated, the data will become inconsistent, which can make data redundant.

The same problem exists for products. Product details repeat in every order. This takes up a lot of space and increases the risk of errors. Because, if a single unique order is deleted, it can result in the removal of the entire record of that product. This can lead to potentially huge data loss.

Normalization fixes this. Each item is stored once. Orders, customers, and products are linked, avoiding duplication. The structure is slightly more complex while setting up, but the data becomes reliable, consistent, and scalable. Simplicity should not come at the cost of losing correctness entirely due to any mistake.



