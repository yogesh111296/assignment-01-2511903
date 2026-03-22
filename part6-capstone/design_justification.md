\## Storage Systems



In this architecture, multiple storage systems are used to meet different requirements. MySQL is used as the OLTP database to store structured patient records, treatment history, and billing data, ensuring strong consistency and reliability. MongoDB is used to store semi-structured data such as doctor notes and patient observations, as it provides flexibility in handling varying data formats. A Data Warehouse is used for analytical reporting, such as monthly summaries of bed occupancy and departmental costs, because it is optimized for aggregation and query performance. A Data Lake is used to store raw and real-time data, such as ICU monitoring device streams, allowing scalable storage of large volumes of data. Finally, a Vector Database is used to store embeddings of patient records and medical notes, enabling semantic search for natural language queries by doctors.



\## OLTP vs OLAP Boundary



The OLTP system includes MySQL and MongoDB, where real-time transactions such as patient updates, treatment entries, and billing occur. These systems prioritize fast writes and data consistency. The OLAP system begins at the Data Warehouse, where cleaned and transformed data from OLTP systems is loaded for analysis and reporting. The Data Warehouse is used for generating insights such as monthly performance reports and trends. The boundary between OLTP and OLAP is the ETL/ELT process, where data is extracted from transactional systems, transformed, and loaded into analytical storage.



\## Trade-offs



One significant trade-off in this design is the increased complexity due to the use of multiple systems. Managing MySQL, MongoDB, Data Lake, Data Warehouse, and a Vector Database requires more infrastructure and maintenance effort. However, this complexity is necessary to handle different data types and workloads efficiently. To mitigate this, centralized data orchestration tools and cloud-managed services can be used to simplify deployment, monitoring, and scaling. This ensures that the system remains maintainable while still benefiting from the strengths of each specialized storage solution.

