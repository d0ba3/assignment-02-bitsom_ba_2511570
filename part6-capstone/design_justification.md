\## Storage Systems



I used different storage systems for each goal based on the type of data:
For patient records and hospital systems, I would use a relational database because it ensures consistency and supports structured data.
For reporting, I used a data warehouse since it is optimized for analytics and aggregation queries like monthly reports.
For real-time ICU data, I chose a time-series database because it handles continuous streaming data efficiently.
For the AI query system, I used a vector database to store embeddings of patient records.
This allows semantic search instead of keyword matching. Each system is chosen based on the nature of data and access pattern, rather than forcing one database to do everything.



\## OLTP vs OLAP Boundary



The OLTP system includes hospital databases like EHR and transactional systems where patient data is created and updated.
These systems focus on fast inserts and updates.

The OLAP system begins after data is moved into the data warehouse through ETL.
At this point, the data is cleaned and structured for analysis. Queries here are read-heavy, such as reports and trends.
The boundary is the data pipeline. Once data leaves transactional systems and enters the warehouse, it becomes analytical.
This separation helps maintain performance and avoids mixing operational workloads with reporting workloads.



\## Trade-offs



One major trade-off is complexity. Using multiple systems like relational databases, data warehouse, time-series database, and vector database increases system complexity.
It requires more maintenance and integration effort. However, using a single system would not handle all use cases well.
To manage this, I would use clear data pipelines and modular design. Each system has a defined role. Monitoring and automation can reduce operational overhead.
This trade-off is acceptable because it improves performance and scalability across different types of workloads.



