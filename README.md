# Telco Customer Churn Analysis

An end-to-end customer churn analysis project using **Python, MySQL, and Power BI**. The project explores customer behaviour, identifies customer segments associated with higher churn, and translates the findings into business recommendations.

## Project Overview

Customer churn occurs when customers stop using a company's services. Understanding which customers are more likely to leave can help a business improve retention and make better decisions.

This project covers the analytical workflow:

1. Understand and inspect the raw dataset.
2. Clean and prepare the data using Python.
3. Explore customer demographics, services, tenure, and charges.
4. Use statistical tests to examine selected relationships with churn.
5. Analyse the data using SQL business questions.
6. Build an interactive, four-page Power BI dashboard.
7. Present findings and business recommendations.

## Repository Structure

```text
Telco-Customer-Churn-Analysis/
│
├── data/
│   ├── raw/
│   │   └── Churn_Original.csv
│   └── processed/
│       └── Churn_Cleaned.csv
│
├── images/
│   └── (dashboard screenshots and project visuals)
│
├── notebooks/
│   ├── 01_Data_Understanding.ipynb
│   ├── 02_Data_Cleaning.ipynb
│   ├── 03_EDA.ipynb
│   └── 04_Statistical_Analysis.ipynb
│
├── powerbi/
│   └── Telco Customer Churn Analysis.pbix
│
├── scripts/
│   └── import_csv.py
│
├── sql/
│   └── churn_analysis_queries.sql
│
├── .gitignore
├── README.md
└── requirements.txt
```

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, exploratory analysis, visualisation, and statistical analysis |
| Pandas, NumPy | Data manipulation and numerical operations |
| Matplotlib, Seaborn | Data visualisation |
| SciPy | Statistical hypothesis testing |
| MySQL | Data storage and business-focused SQL analysis |
| Power BI | Interactive dashboard and business insights |
| Jupyter Notebook | Organising and documenting the Python workflow |
| GitHub | Version control and project portfolio |

## Dataset

The dataset contains **7,043 customer records** and **21 columns** describing customer demographics, account information, subscribed services, tenure, charges, and churn status.

The target column is `Churn`:
- `Yes` — the customer churned.
- `No` — the customer stayed.

The repository keeps the source dataset in `data/raw/` and the prepared dataset in `data/processed/`.

### Data-cleaning note

The original `TotalCharges` column contains 11 blank values. These records have zero tenure. In the cleaned dataset, those blank values were converted to `0.0` after checking the zero-tenure condition. The original CSV is retained separately so the cleaning decision is transparent.

## Analysis Workflow

### 1. Python Notebooks

Run the notebooks in this order:

1. `01_Data_Understanding.ipynb` — dataset structure, columns, data types, and initial quality checks.
2. `02_Data_Cleaning.ipynb` — missing-value handling, data preparation, and export of the cleaned dataset.
3. `03_EDA.ipynb` — customer characteristics, service usage, tenure, financial patterns, and churn comparisons.
4. `04_Statistical_Analysis.ipynb` — hypothesis tests and a consolidated results summary.

The notebooks use project-relative path detection. Start Jupyter from the repository root or from the `notebooks/` directory.

### 2. SQL Analysis

The `sql/churn_analysis_queries.sql` file contains organised MySQL queries for:

- Data understanding and data-quality checks
- Overall churn and retention
- Customer demographics
- Contract, internet service, and payment methods
- Service usage
- Tenure analysis
- Financial analysis
- Customer segmentation and advanced business questions

The `scripts/import_csv.py` file supports importing the CSV data into MySQL. Update the database connection settings locally before running it. Do not commit database passwords or other credentials.

The SQL script assumes a database named `churn_analysis` and a table named `churn`. Review the table and column names in your own MySQL setup before execution.

### 3. Power BI Dashboard

The Power BI report contains four pages:

1. **Overall Customer Churn** — high-level customer and churn KPIs.
2. **Customer Segmentation** — churn patterns across customer groups and services.
3. **Revenue & Financial Analysis** — monthly and accumulated customer-charge analysis.
4. **Key Insights & Business Recommendations** — important findings and suggested retention actions.

Open `powerbi/Telco Customer Churn Analysis.pbix` using Power BI Desktop.

## Key Findings

The dataset-level overview shows:

| Metric | Result |
|---|---:|
| Total customers | 7,043 |
| Churned customers | 1,869 |
| Retained customers | 5,174 |
| Overall churn rate | 26.54% |
| Retention rate | 73.46% |

The segment analysis highlights several groups with comparatively high churn rates:

| Customer segment | Churn rate |
|---|---:|
| Tenure: 0–12 months | 47.44% |
| Electronic check payment | 45.29% |
| Month-to-month contract | 42.71% |
| Fiber optic internet service | 41.89% |
| Senior citizens | 41.68% |

These are descriptive segment-level rates. They show where churn is higher in this dataset; they do not by themselves establish that a particular service or customer attribute causes churn.

## Business Recommendations

Based on the observed patterns, possible retention actions include:

- Strengthen onboarding and early-stage customer support.
- Review the customer experience and pricing/value proposition for month-to-month customers.
- Investigate payment friction among electronic-check customers and encourage convenient payment options.
- Review service quality and support for fiber-optic customers.
- Develop targeted retention communication for customer groups with higher observed churn.

These recommendations should be evaluated with further business data and controlled experiments before implementation.

## Installation and Usage

### Python environment

Create and activate a virtual environment if desired, then install the dependencies:

```bash
python -m venv .venv
```

Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Start Jupyter:

```bash
jupyter notebook
```

Open the notebooks from the `notebooks/` folder and run them in the order listed above.

### MySQL

1. Install and start MySQL.
2. Create or select the `churn_analysis` database.
3. Import the dataset into a table named `churn`, or review and configure `scripts/import_csv.py`.
4. Configure database credentials locally; never place real passwords in a public repository.
5. Open and run the queries in `sql/churn_analysis_queries.sql`.

## Notes and Limitations

- Results depend on the dataset and the way it is imported and cleaned.
- The SQL file is a collection of analysis queries; execute and validate them against your own MySQL table.
- `TotalCharges` represents accumulated customer charges in the dataset. It should not automatically be interpreted as recognised company revenue.
- Segment churn rates are observational and should not be interpreted as proof of causation.
- The project focuses on analysis and dashboarding; it does not claim to deploy a churn-prediction model.

## Author

**Your Name**

Add your preferred contact or portfolio links here, such as LinkedIn and GitHub.
