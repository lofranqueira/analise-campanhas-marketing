# Marketing Campaign Analysis and Customer Conversion

## Project Overview

Data analysis project developed using **PostgreSQL, SQL, and Python**, based on a bank's direct marketing campaign dataset.

The goal is to analyze campaign performance, identify customer profiles associated with higher conversion rates, and investigate how contact channels, campaign history, and economic indicators relate to customer subscription decisions.

## Dataset

- **Dataset:** Bank Marketing
- **Source:** [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/222/bank+marketing)
- **Records:** 41,188
- **Variables:** 21
- **Target variable:** `y` (whether the customer subscribed to a term deposit)

## Tools and Technologies

- PostgreSQL
- SQL
- Python
- Pandas
- Matplotlib
- Google Colab

## Analysis Workflow

1. Data import and initial exploration
2. Data quality assessment
3. Overall campaign performance and conversion rate
4. Customer profile analysis
5. Contact channel and campaign performance analysis
6. Previous campaign history analysis
7. Economic indicator analysis
8. Data visualization and interpretation of findings

## Key Findings

- The overall conversion rate was **11.27%**.
- Customers working as students had a conversion rate of **31.43%**.
- Customers over 60 years old had a conversion rate of **45.49%**.
- The cellular contact channel achieved a conversion rate of **14.74%**, compared to **5.23%** for telephone contacts.
- Customers whose previous campaign outcome was successful had a conversion rate of **65.11%**.
- Conversion rates tended to decrease as the number of contacts during the current campaign increased.

## Methodological Considerations

- The results show associations, not necessarily causal relationships.
- Call duration is only known after the call ends. Therefore, it should not be used as a predictive feature when targeting customers before a call.
- Results from groups with very small sample sizes should be interpreted with caution.
- Economic indicators may reflect broader time-related effects and should not be interpreted as isolated causes of conversion.

## Repository Structure

```text
analise-campanhas-marketing/
│
├── analise_campanhas_marketing.ipynb
├── analises_campanhas_marketing.sql
├── indicadores_campanhas_marketing.csv
└── README.md
```

## Expected Outcome

This project demonstrates practical skills in SQL querying, data cleaning and exploration, exploratory data analysis, data visualization, and the interpretation of business indicators to support data-driven decision-making.
