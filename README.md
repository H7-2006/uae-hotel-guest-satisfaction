# UAE Hotel Guest Satisfaction Analysis

A statistical data analysis project investigating the key factors that influence guest satisfaction in UAE hotels using **R** and **multiple linear regression**.

## Project Overview

This project analyzes a dataset of **500 hotel guest records** to understand how different factors affect overall guest satisfaction.

The analysis focuses on five predictors:

* Room price per night
* Cleanliness rating
* Service quality
* Distance from the city center
* Loyalty program membership

## Objectives

The main objectives of this project were to:

* Clean and prepare the dataset for analysis
* Explore relationships between hotel characteristics and guest satisfaction
* Build a multiple linear regression model
* Identify statistically significant predictors of guest satisfaction
* Evaluate the model's predictive performance using different train-test splits

## Tools & Techniques

* **R**
* Data Cleaning
* Exploratory Data Analysis (EDA)
* Data Visualization
* Multiple Linear Regression
* Hypothesis Testing
* Regression Diagnostics
* Train-Test Evaluation
* Pearson & Spearman Correlation
* Mean Squared Error (MSE)

## Data Preparation

Missing values were identified in several predictor variables and handled using **median imputation**, allowing all 500 observations to remain in the analysis.

## Model

A multiple linear regression model was used with **Guest Satisfaction** as the response variable.

The predictors included room price, cleanliness, service quality, distance from the city center, and loyalty program membership.

## Key Results

* The regression model achieved an **R² of 0.665**, explaining approximately **66.5% of the variation** in guest satisfaction.
* All five predictors were statistically significant at the 5% significance level.
* **Service quality** was the strongest positive predictor of guest satisfaction.
* Cleanliness and loyalty program membership were positively associated with satisfaction.
* Higher room prices and greater distance from the city center were associated with lower guest satisfaction.

## Visualizations

### Guest Satisfaction vs Key Predictors

The plots below show the relationships between guest satisfaction and four continuous predictors: room price, cleanliness, service quality, and distance from the city center.

![Guest Satisfaction vs Key Predictors](satisfaction_predictors.png)

### Regression Diagnostics

Regression diagnostic plots were used to assess the assumptions and overall suitability of the multiple linear regression model.

![Regression Diagnostics](regression_diagnostics.png)

## Model Evaluation

Predictive performance was evaluated using three train-test configurations:

* 50% training / 50% testing
* 70% training / 30% testing
* 90% training / 10% testing

Each configuration was repeated **1,000 times** to compare prediction performance and stability.

The 50/50 split produced the most stable results across repeated experiments.

## Repository Contents

`hotel_satisfaction_analysis.R` — R script containing the data cleaning, statistical analysis, regression modeling, diagnostics, and model evaluation.

## Future Improvements

Future versions of this project could:

* Compare linear regression with additional machine learning models
* Perform feature engineering
* Develop an interactive dashboard for the results
* Test the analysis on a larger real-world hotel dataset

## Authors

**Hanan Wael Hamid Mohammed**
Data Science & Artificial Intelligence Student
United Arab Emirates University

*This project was originally completed as a collaborative academic project.*
