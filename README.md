# Term Deposit Subscription Prediction

## Overview

This project, completed for my M.Sc. in Business Analytics at Queen’s University Belfast, uses logistic regression in R to predict term deposit subscriptions for a retail bank. The goal was to identify factors influencing customer subscriptions to optimize marketing strategies and customer service training. This showcases my skills in R programming, statistical modeling, data visualization, and financial data analysis, relevant to Data Analyst roles.

## Dataset

- **Source**: Proprietary dataset (`term.xlsx`) included in the `data/` folder along with data dictionary.
- **Description**: Includes customer demographics (age, marital status), campaign details (contact method, previous outcome), and economic indicators (consumer confidence index, employment variation rate).
- **Preprocessing**: Removed age outliers (&gt;95), handled NA values in marital status, and converted categorical variables to factors.
- **Access**: Contact srasam01@qub.ac.uk for authorized access to the dataset.

## Tools Used

- **Programming**: R (readxl, dplyr, caret, car, ggplot2)
- **Analysis**: Logistic regression, Pearson correlation, chi-square tests
- **Visualization**: ggplot2 for histograms, boxplots, and bar plots

## Methodology

- **Data Cleaning**: Filtered outliers and NA values for data quality.
- **Exploratory Analysis**: Used Pearson correlation for numerical variables (age, campaign, consumer confidence index) and chi-square tests for categorical variables (contact method, previous outcome).
- **Modeling**: Trained three logistic regression models:
  - Model 1: Age, contact method, campaign, previous outcome.
  - Model 2: Added employment variation rate, consumer price index.
  - Model 3: Added consumer confidence index (best performer).
- **Evaluation**: Assessed models using residual deviance, AIC, Hosmer-Lemeshow R-squared, odds ratios, confidence intervals, residuals, Cook’s distance, and VIF for multicollinearity.
- **Visualizations**: Created plots to explore relationships (age distribution, campaign intensity, previous campaign outcomes).

## Results

- **Model Performance**: Model 3 achieved 89.64% accuracy, with a Hosmer-Lemeshow R-squared of 0.199, residual deviance of 18517, and AIC of 18535.
- **Key Findings**:
  - Customers with successful past campaign outcomes had 654% higher odds of subscribing.
  - Telephone contact reduced odds by 62%, suggesting alternative methods may be more effective.
  - Consumer price index increased odds by 259%, linking inflation to subscription interest.
  - High sensitivity (98.68%) for “no” predictions, but low specificity (18.79%) for “yes” predictions indicates potential bias.
- **Visualizations** (in `output/`):
  - Age Distribution: Older customers slightly more likely to subscribe.
  - Campaign Boxplot: Limited impact of campaign intensity.
  - Previous Outcome Bar Plot: Strong influence of past campaign success.

## Relevance to Data Analyst Roles

This project demonstrates my ability to:

- Analyze financial data to derive actionable marketing insights.
- Apply statistical modeling (logistic regression) to predict business outcomes.
- Create visualizations using ggplot2 to support data-driven decisions.
- Evaluate model performance with statistical rigor, ensuring robust solutions.

## How to Run

1. Clone the repository:

   ```bash
   git clone https://github.com/sarveshrasam/term-deposit-prediction
   ```

2. Install R dependencies:

   ```R
   install.packages(c("readxl", "dplyr", "caret", "car", "ggplot2"))
   ```

3. Place the proprietary dataset (`term.xlsx`) in the `data/` folder.

4. Run the script:

   ```R
   source("scripts/term_deposit_analysis.R")
   ```

5. View results and visualizations in the `output/` folder.

## License

MIT License