# DataPulse | End-to-End E-Commerce Analytics & Business Intelligence Platform



### Turning E-Commerce Transactional Data into Actionable Business Insights



**DataPulse** is an end-to-end Business Intelligence and Analytics platform developed using Python, PostgreSQL and Microsoft Power BI. The project analyzes the Brazilian E-Commerce Public Dataset by Olist to understand business performance across revenue, customer behaviour, product categories, payment methods and delivery operations.



The solution transforms raw transactional data into structured analytical datasets and interactive dashboards, enabling business stakeholders to monitor performance, identify operational challenges and make data-driven decisions.



\---



## 1. Business Problem



E-commerce businesses generate large volumes of data through customer transactions, product purchases, payment activities and order deliveries. However, raw transactional data alone does not provide a clear understanding of business performance.



Business stakeholders need answers to important questions:



\- Which product categories generate the highest revenue?

\- How many customers return to make repeat purchases?

\- Which customer segments contribute most to business revenue?

\- Are orders being delivered within the estimated delivery dates?

\- Which geographical regions experience the highest delivery delays?

\- Which payment methods are most frequently used?

\- How does revenue and delivery performance change over time?



Without a structured analytics solution, identifying these patterns requires manually examining multiple datasets and performing repetitive analysis.



**The objective was to build a centralized analytics platform that converts raw e-commerce data into meaningful business insights and supports better business decision-making.**



\---



## 2. Project Solution



To address these challenges, I developed DataPulse using a structured data analytics workflow.



The project combines Python-based data inspection, PostgreSQL-based data management and SQL analytics, and Power BI-based business intelligence.



### Data Analytics Workflow



**Stage 1 â€“ Data Inspection and Preparation**



\- Used Python and Pandas to inspect the available datasets.

\- Examined dataset structures, column information and data quality.

\- Developed Python scripts for data inspection and loading.



**Stage 2 â€“ Database Management and SQL Analytics**



\- Imported the Olist datasets into PostgreSQL.

\- Organized raw datasets under a dedicated database schema.

\- Developed SQL queries using joins, aggregations, filtering, conditional logic and window functions.

\- Created analytical views to support customer, product, payment, revenue and delivery analysis.

\- Implemented RFM-based customer segmentation.



**Stage 3 â€“ Business Intelligence and Visualization**



\- Connected PostgreSQL analytical views to Power BI.

\- Developed DAX measures for key business performance indicators.

\- Designed four interactive dashboard pages.

\- Used charts, KPI cards, filters and slicers to make business insights accessible.



\---



## 3. Technology Stack



| Technology | Role in the Project |

|---|---|

| Python | Data inspection and preparation |

| Pandas | Data manipulation and analysis |

| PostgreSQL | Database management and analytical processing |

| SQL | Data transformation and business analysis |

| Microsoft Power BI | Interactive business intelligence dashboards |

| DAX | KPI calculations and analytical measures |

| Git | Version control |

| GitHub | Project hosting and documentation |



\---



## 4. Dashboard Architecture



The DataPulse dashboard is organized into four analytical sections.



### Page 1 â€“ Executive Overview



Provides a consolidated overview of the overall e-commerce business.



**Business questions addressed:**

\- What is the overall revenue generated?

\- How many orders and customers are represented?

\- What is the average order value?

\- How does revenue change month over month?

\- Which product categories contribute most to revenue?

\- How is payment value distributed across payment methods?



**Key visuals:**

\- Total Revenue KPI

\- Total Orders KPI

\- Total Customers KPI

\- Average Order Value KPI

\- Monthly Revenue Trend

\- Top Product Categories by Revenue

\- Revenue Distribution by Payment Method



### Page 2 â€“ Customer Intelligence & Segmentation



Analyzes customer purchasing behaviour and identifies opportunities to improve customer retention.



**Business questions addressed:**

\- How many customers are one-time buyers?

\- How many customers make repeat purchases?

\- Which customer segments generate the most revenue?

\- How frequently do customers purchase?

\- How recently have customers made their purchases?



**Key analytical components:**

\- Total Customer Count

\- Repeat Customer Count

\- One-Time Customer Count

\- Average Customer Spending

\- Customer Segment Distribution

\- Revenue by Customer Segment

\- Customer Purchase Frequency

\- Customer Recency Score Distribution



**RFM Analysis**



Implemented Recency, Frequency and Monetary analysis to classify customers into six segments:



\- Champions

\- Loyal Customers

\- Potential Loyalists

\- At Risk

\- Lost Customers

\- Others



This segmentation helps identify valuable customers and groups that may require retention-focused business strategies.



### Page 3 â€“ Delivery & Operations Analysis



Evaluates delivery efficiency and identifies geographical and monthly delivery performance patterns.



**Business questions addressed:**

\- What percentage of delivered orders arrived on time?

\- How many orders experienced delivery delays?

\- Which states have higher delivery delay percentages?

\- Which states contribute the highest number of delayed orders?

\- How does delivery performance change over time?

\- What is the average delivery delay?



**Key visuals:**

\- Total Delivered Orders

\- On-Time Orders

\- Delayed Orders

\- Delivery Delay Rate

\- Average Delivery Delay in Days

\- Monthly On-Time vs Delayed Orders

\- Delivery Delay Percentage by State

\- Delayed Orders by State

\- On-Time Deliveries by State



### Page 4 â€“ Product & Payment Insights



Evaluates product category performance and customer payment behaviour.



**Business questions addressed:**

\- Which product categories generate the highest revenue?

\- Which categories have the highest sales volume?

\- How is payment value distributed across payment methods?

\- Which payment methods have higher average payment values?

\- How do product categories compare in terms of revenue contribution?



**Key visuals:**

\- Total Product Revenue

\- Total Items Sold

\- Total Payment Value

\- Number of Payment Methods

\- Top 10 Product Categories by Revenue

\- Revenue Distribution by Payment Method

\- Top 10 Product Categories by Items Sold

\- Average Payment Value by Method

\- Product Category Revenue vs Sales Volume

\- Product Category Revenue Contribution



\---



## 5. Key Analytical Findings



The analysis revealed several important patterns in the Olist e-commerce dataset.



### A. Customer Behaviour



\- Identified **96,096 unique customers**.

\- **93,099 customers** made only one purchase.

\- **2,997 customers** made repeat purchases.

\- The customer purchase frequency analysis showed that the business had a very high proportion of one-time buyers.

\- RFM segmentation identified At Risk customers as the largest revenue-contributing segment in the final segmentation output.



**Business implication:** Customer retention and repeat-purchase strategies represent an important opportunity to improve long-term customer engagement.



### B. Delivery Performance



\- Analyzed approximately **96,470 delivered orders** with valid delivery timestamps.

\- **88,644 orders** were delivered on time.

\- **7,826 orders** experienced delivery delays.

\- Overall on-time delivery performance was approximately **91.89%**.

\- Delivery delay rate was approximately **8.11%**.

\- Average delay among delayed orders was approximately **9.55 days**.



**Business implication:** Although most eligible orders were delivered on time, delayed deliveries still represent an operational area that requires attention.



### C. Geographical Delivery Analysis



The state-wise analysis revealed differences between delivery delay percentage and absolute delayed order volume.



| State | Delay Percentage | Delayed Orders |

|---|---:|---:|

| AL | 23.93% | 95 |

| MA | 19.67% | 141 |

| PI | 15.97% | 76 |

| CE | 15.32% | 196 |

| RJ | 13.47% | 1,664 |

| SP | 5.89% | 2,387 |

| RO | 2.88% | 7 |



**Business implication:** AL has the highest delay percentage, while SP has the highest delayed order volume. Operational decisions should consider both relative delay rates and absolute order volumes.



### D. Product Performance



The highest-revenue product categories included:



| Product Category | Revenue (Approx.) |

|---|---:|

| Beauty & Health | R$1.26M |

| Watches & Gifts | R$1.21M |

| Bed, Bath & Table | R$1.04M |

| Sports & Leisure | R$988K |

| Computers & Accessories | R$912K |



**Business implication:** These categories represent important revenue contributors and can be examined further when planning product-focused business strategies.



### E. Payment Analysis



The payment analysis covered approximately **105,886 payment records**.



| Payment Method | Share of Payment Records |

|---|---:|

| Credit Card | 73.92% |

| Boleto | 19.04% |

| Voucher | 5.56% |

| Debit Card | 1.47% |

| Not Defined | Remaining share |



Total payment value analyzed was approximately **R$16.01 million**.



**Business implication:** Credit cards dominate payment activity, indicating that they are the most frequently used payment method in the analyzed dataset.



*Note: Payment-record percentages represent the distribution of payment records, not the percentage share of total payment revenue.*



\---



## 6. Business Value and Outcomes



DataPulse demonstrates how raw transactional data can be transformed into structured business intelligence.



The project provides the following analytical value:



**Centralized Business Monitoring**



Consolidates important business KPIs into a four-page interactive dashboard.



**Customer Retention Insights**



Identifies one-time buyers, repeat buyers and RFM customer segments to support customer retention analysis.



**Operational Performance Monitoring**



Highlights delivery delays, regional differences and monthly delivery performance patterns.



**Product Revenue Analysis**



Identifies high-performing product categories and compares revenue


