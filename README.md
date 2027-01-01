\# DataPulse | End-to-End E-Commerce Analytics \& Business Intelligence Platform



\### Transforming raw e-commerce data into actionable business insights using Python, PostgreSQL and Power BI.



DataPulse is an end-to-end Business Intelligence and Analytics project built using the \*\*Brazilian E-Commerce Public Dataset by Olist\*\*. It transforms raw transactional data into structured analytical datasets and interactive dashboards to help understand business performance, customer behaviour, product sales, payment patterns and delivery operations.



\---



\## 1. Business Problem



E-commerce businesses generate large volumes of transactional data through customer purchases, product sales, payments and order deliveries. However, raw data alone does not provide a clear picture of business performance.



Business stakeholders need answers to important questions:



\- Which product categories generate the highest revenue?

\- How many customers make repeat purchases?

\- Which customer segments contribute the most revenue?

\- Are orders reaching customers within their estimated delivery dates?

\- Which geographical regions experience the highest delivery delays?

\- Which payment methods are most frequently used?

\- How do revenue and delivery performance change over time?



Without a centralized analytics solution, answering these questions requires manually examining multiple datasets and performing repetitive analysis.



\*\*The business objective was to build a centralized analytics platform that converts raw e-commerce data into meaningful insights and supports data-driven decision-making.\*\*



\---



\## 2. Project Solution



DataPulse addresses this problem through a structured analytics workflow that combines Python, PostgreSQL and Power BI.



The project follows an end-to-end data pipeline:



1\. \*\*Data Inspection:\*\* Examined the Olist datasets to understand their structure, columns, relationships and data quality.

2\. \*\*Data Preparation:\*\* Used Python and Pandas to inspect and prepare datasets for analysis.

3\. \*\*Data Storage:\*\* Organized the raw datasets and loaded them into PostgreSQL.

4\. \*\*SQL Analytics:\*\* Used SQL joins, aggregations, CTEs, date functions and window functions to develop analytical views.

5\. \*\*Customer Segmentation:\*\* Implemented RFM analysis to classify customers based on purchasing behaviour.

6\. \*\*Business Intelligence:\*\* Connected Power BI to PostgreSQL and developed four interactive dashboard pages.

7\. \*\*Insight Generation:\*\* Analyzed business performance across revenue, customers, products, payments and delivery operations.



\---



\## 3. Technology Stack



| Technology | Purpose |

|---|---|

| Python | Data inspection and preparation |

| Pandas | Data manipulation and analysis |

| PostgreSQL | Relational data storage and querying |

| SQL | Data transformation and analytical views |

| Microsoft Power BI | Interactive dashboards and reporting |

| DAX | Business measures and KPI calculations |

| Git \& GitHub | Version control and project documentation |



\---



\## 4. Dashboard Overview



The DataPulse Power BI report contains four analytical sections.



\### 4.1 Executive Dashboard



Provides a high-level overview of overall business performance.



Key metrics and analysis:

\- Total Revenue

\- Total Orders

\- Total Customers

\- Average Order Value

\- On-Time Delivery Percentage

\- Delayed Orders

\- Monthly Revenue Trends

\- Top 10 Product Categories by Revenue

\- Revenue Distribution by Payment Method



!\[Executive Dashboard](screenshots/executive\_dashboard.png)



\### 4.2 Customer Intelligence \& Segmentation



Analyzes customer purchasing behaviour and identifies valuable customer segments using RFM analysis.



Key metrics and analysis:

\- Total Customers

\- One-Time Customers

\- Repeat Customers

\- Average Customer Spending

\- Revenue by Customer Segment

\- Customer Purchase Frequency

\- Customer Segment Distribution

\- Customer Recency Score Distribution



!\[Customer Intelligence Dashboard](screenshots/customer\_intelligence.png)



\### 4.3 Delivery \& Operations Analysis



Evaluates delivery efficiency and identifies geographical areas experiencing delivery issues.



Key metrics and analysis:

\- Total Delivered Orders

\- On-Time Orders

\- Delayed Orders

\- Delivery Delay Rate

\- Delivery Delay Percentage by State

\- Monthly On-Time vs Delayed Orders

\- Delayed Orders by State

\- Geographical Delivery Performance



!\[Delivery Operations Dashboard](screenshots/delivery\_operations.png)



\### 4.4 Product \& Payment Insights



Examines product category performance, sales volume and customer payment preferences.



Key metrics and analysis:

\- Total Items Sold

\- Total Product Revenue

\- Total Payment Value

\- Number of Payment Methods

\- Average Payment Value by Method

\- Top 10 Product Categories by Items Sold

\- Top 10 Product Categories by Revenue

\- Product Category Revenue vs Sales Volume

\- Product Category Revenue Contribution

\- Revenue Distribution by Payment Method



!\[Product and Payment Dashboard](screenshots/product\_payment\_insights.png)



\---



\## 5. Key Analytical Findings



The analysis produced several useful business findings.



\### Business Performance

\- Total payment value was approximately \*\*R$16.01 million\*\*.

\- The dataset contained \*\*99,441 orders\*\*.

\- Total product revenue based on item prices was approximately \*\*R$13.59 million\*\*.



\### Customer Behaviour

\- Identified \*\*96,096 unique customers\*\*.

\- \*\*93,099 customers\*\* made one purchase.

\- \*\*2,997 customers\*\* made repeat purchases.

\- RFM analysis classified customers into six segments: Champions, Loyal Customers, Potential Loyalists, At Risk, Lost Customers and Others.

\- At Risk customers represented a significant revenue opportunity, contributing approximately \*\*R$5.48 million\*\* in historical customer spending.



\### Delivery Performance

\- Analyzed \*\*96,470 delivered orders\*\* with valid delivery timestamps.

\- \*\*88,644 orders\*\* were delivered on time.

\- The on-time delivery rate was approximately \*\*91.89%\*\*.

\- \*\*7,826 orders\*\* were delayed, representing approximately \*\*8.11%\*\*.

\- Alagoas (AL) recorded the highest delay percentage at approximately \*\*23.93%\*\*.

\- São Paulo (SP) had the highest number of delayed orders, with \*\*2,387\*\*.



\### Product \& Payment Performance

\- Total items sold were approximately \*\*112,650\*\*.

\- Beauty \& Health was the highest-revenue product category, generating approximately \*\*R$1.26 million\*\*.

\- Watches \& Gifts generated approximately \*\*R$1.21 million\*\*.

\- Credit cards accounted for approximately \*\*78.34%\*\* of total payment value, making them the dominant payment method.



\---



\## 6. Business Outcomes \& Value



The project demonstrates how transactional data can be converted into practical business intelligence.



| Business Area | Insight Generated | Potential Business Value |

|---|---|---|

| Revenue | Identified revenue trends and leading product categories | Support sales planning and product strategy |

| Customer Analytics | Identified repeat customers and RFM segments | Help prioritize customer retention initiatives |

| Delivery Operations | Identified states with higher delivery delay rates | Support logistics improvement and operational monitoring |

| Product Performance | Compared product revenue and sales volume | Help identify high-performing product categories |

| Payment Analytics | Identified preferred payment methods | Support payment strategy and transaction analysis |



The analysis highlights opportunities to improve customer retention, monitor delivery performance, optimize product decisions and strengthen business reporting.



\---



\## 7. Project Structure



```text

DataPulse/

│

├── data/

│   └── raw/                  # Local raw datasets (not tracked by Git)

│

├── dbt/                      # dbt project directory

│

├── docs/

│   └── data\_inspection\_report.txt

│

├── powerbi/

│   └── DataPulse.pbix

│

├── screenshots/

│   ├── executive\_dashboard.png

│   ├── customer\_intelligence.png

│   ├── delivery\_operations.png

│   └── product\_payment\_insights.png

│

├── sql/

│   └── analytics\_views.sql

│

├── src/

│   ├── inspect\_data.py

│   └── load\_data.py

│

├── tests/

│

├── .env                      # Local configuration (not tracked)

├── .gitignore

└── README.md

```



\---



\## 8. Analytical Techniques Implemented



\*\*Python \& Pandas\*\*

\- Dataset inspection

\- Data structure and quality checks

\- Data preparation



\*\*PostgreSQL \& SQL\*\*

\- Multi-table joins

\- Aggregations and grouping

\- Common Table Expressions (CTEs)

\- Date and time analysis

\- Window functions

\- Analytical SQL views

\- Customer-level aggregation



\*\*Customer Segmentation\*\*

\- Recency

\- Frequency

\- Monetary value

\- RFM scoring using NTILE

\- Customer segment classification



\*\*Power BI \& DAX\*\*

\- KPI cards and calculated measures

\- Revenue and customer analysis

\- Delivery performance visualization

\- Product and payment comparisons

\- Interactive slicers and dashboards



\---



\## 9. Dataset



\*\*Source:\*\* Brazilian E-Commerce Public Dataset by Olist



The dataset contains information about:

\- Customers

\- Orders

\- Order items

\- Products

\- Payments

\- Sellers

\- Geolocation

\- Product category translations

\- Customer reviews



The dataset is publicly available through Kaggle:



\[Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)



\*\*Note:\*\* The original CSV datasets are excluded from this repository to keep the repository lightweight. Download the dataset from the source and place the required CSV files inside the `data/raw/` directory before running the data-loading scripts.



\---



\## 10. How to Run the Project



\### Prerequisites

\- Python 3.x

\- PostgreSQL

\- Microsoft Power BI Desktop

\- Git



\### Step 1: Clone the repository



```bash

git clone https://github.com/Harvansh26/DataPulse-Ecommerce-Analytics.git

cd DataPulse-Ecommerce-Analytics

```



\### Step 2: Create a virtual environment



```bash

python -m venv .venv

```



Activate it on Windows PowerShell:



```powershell

.\\.venv\\Scripts\\Activate.ps1

```



\### Step 3: Install dependencies



Install the required Python packages used by the project:



```bash

pip install pandas sqlalchemy psycopg2-binary python-dotenv

```



\### Step 4: Configure PostgreSQL



Create a PostgreSQL database named:



```sql

CREATE DATABASE datapulse;

```



Configure your local database credentials in the `.env` file according to the connection settings used by the Python scripts.



\### Step 5: Prepare the dataset



Download the Olist dataset and place the required CSV files in:



```text

data/raw/

```



\### Step 6: Run the Python scripts



```bash

python src/inspect\_data.py

python src/load\_data.py

```



\### Step 7: Create analytical SQL views



Execute the SQL statements in:



```text

sql/analytics\_views.sql

```



Ensure the raw tables have been loaded into PostgreSQL before executing the analytical views.



\### Step 8: Open the Power BI dashboard



Open:



```text

powerbi/DataPulse.pbix

```



Configure the PostgreSQL connection for your local environment if prompted.



\---



\## 11. Important Notes



\- Revenue figures are presented in Brazilian Real (BRL).

\- Total payment value and product revenue are different metrics: payment value includes payment transactions, whereas product revenue is calculated from product item prices.

\- Delivery analysis uses delivered orders with valid delivery timestamps.

\- RFM segmentation uses the dataset's historical observation date of 18 October 2018 as its reference date.

\- The dashboards provide historical and descriptive analytics; they are not predictive forecasting models.



\---



\## 12. Author



\*\*Harvansh Singh Dhanjal\*\*



Master of Computer Applications (MCA)



GitHub: \[@Harvansh26](https://github.com/Harvansh26)



Project: \[DataPulse – E-Commerce Analytics](https://github.com/Harvansh26/DataPulse-Ecommerce-Analytics)



\---



\*DataPulse — Turning transactional data into business intelligence.\*

