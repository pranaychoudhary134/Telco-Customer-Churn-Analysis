# Telco Customer Churn Analysis — Corrected Notebook Package

## Folder structure

```text
Telco_Customer_Churn_Corrected_Package/
├── data/
│   ├── raw/
│   │   └── Churn_Original.csv
│   └── processed/
│       └── Churn_Cleaned.csv
└── notebooks/
    ├── 01_Data_Understanding.ipynb
    ├── 02_Data_Cleaning.ipynb
    ├── 03_EDA.ipynb
    └── 04_Statistical_Analysis.ipynb
```

## Run order

Run the notebooks in this order:

1. `01_Data_Understanding.ipynb`
2. `02_Data_Cleaning.ipynb`
3. `03_EDA.ipynb`
4. `04_Statistical_Analysis.ipynb`

The notebooks locate the project root by searching the current working directory and its parent folders. They can therefore be run with Jupyter started from the repository root or from the `notebooks/` folder.

## Main corrections

- Standardized raw and processed CSV paths.
- Added validation before replacing missing `TotalCharges` with zero. The replacement is only allowed when all affected records have zero tenure.
- Aligned Python tenure groups with the five groups used in the Power BI dashboard.
- Calculated the overall churn-rate reference line from the loaded dataset rather than hard-coding 26.54%.
- Corrected each statistical hypothesis decision to use its own p-value.
- Rebuilt the statistical notebook so it runs from a fresh kernel and reports the five tests in one results table.

## Dependencies

Install the packages listed in `requirements.txt` before running the notebooks.
