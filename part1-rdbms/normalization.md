## Anomaly Analysis

### Insert Anomaly
In the current flat structure, we cannot add a new product unless it is part of an order.
For example, if a new product "Wireless Mouse" is introduced but no order exists yet, there is no way to store it in the table without inserting dummy order data.

### Update Anomaly
Customer information is repeated across multiple rows. For example, if customer "Rahul Sharma" appears in multiple rows and their city changes from Mumbai to Pune, we must update all rows. Missing even one row leads to inconsistent data.

### Delete Anomaly
If the only order containing a specific product is deleted, all information about that product is lost.
For example, deleting the row for OrderID 101 may remove the only record of a product, causing loss of product data.

## Normalization Justification

Keeping all data in a single table may appear simpler initially, but it introduces serious data integrity and maintenance issues. In the given dataset, customer, product, and sales representative details are repeated across multiple rows. This redundancy leads to update anomalies, where a single change (such as updating a customer's city) must be applied in multiple places, increasing the risk of inconsistency.

Additionally, insert anomalies occur because new entities like products or customers cannot be added independently without creating artificial order records. Delete anomalies are also problematic; removing an order may unintentionally delete important product or customer information if that data exists only in that row.

By normalizing the data into separate tables such as Customers, Products, Orders, and Sales Representatives, redundancy is minimized and each entity is stored only once. Relationships are maintained using foreign keys, ensuring consistency and integrity.

Normalization to Third Normal Form (3NF) ensures that all attributes depend only on the primary key, eliminating transitive dependencies. This results in a cleaner, scalable, and more reliable database design, which is essential for real-world applications.