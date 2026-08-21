# 1. Read the data
hotel <- read.csv("hotel_satisfaction.csv")
# 2. Data cleaning
# Check missing values
colSums(is.na(hotel))
# Median imputation for numeric predictors with missing values
hotel$Room_Price_per_Night[is.na(hotel$Room_Price_per_Night)] <- median(hotel$Room_Price_per_Night, na.rm = TRUE)
hotel$Cleanliness_Rating[is.na(hotel$Cleanliness_Rating)] <- median(hotel$Cleanliness_Rating, na.rm = TRUE)
hotel$Service_Quality[is.na(hotel$Service_Quality)] <- median(hotel$Service_Quality, na.rm = TRUE)
hotel$Distance_from_City_Center[is.na(hotel$Distance_from_City_Center)] <- median(hotel$Distance_from_City_Center, na.rm = TRUE)
# 3. Basic summaries
summary(hotel)
str(hotel)
# Descriptive statistics table
summary_table <- data.frame(
  Variable = names(hotel),
  Missing = c(0, 0, 0, 0, 0, 0),
  Mean = sapply(hotel, mean),
  SD = sapply(hotel, sd),
  Min = sapply(hotel, min),
  Median = sapply(hotel, median),
  Max = sapply(hotel, max)
)
print(summary_table)
write.csv(summary_table, "descriptive_statistics.csv", row.names = FALSE)
# 4. Graphs
par(mfrow = c(2, 3))
for(i in 1:ncol(hotel)) {
  hist(hotel[, i], main = names(hotel)[i], xlab = names(hotel)[i], col = "lightblue", border = "black")
}
par(mfrow = c(1, 1))
# Scatter plots for continuous predictors
par(mfrow = c(2, 2))
plot(hotel$Room_Price_per_Night, hotel$Guest_Satisfaction,
     xlab = "Room Price per Night", ylab = "Guest Satisfaction", main = "Satisfaction vs Price")
abline(lm(Guest_Satisfaction ~ Room_Price_per_Night, data = hotel), col = "red", lwd = 2)

plot(hotel$Cleanliness_Rating, hotel$Guest_Satisfaction,
     xlab = "Cleanliness Rating", ylab = "Guest Satisfaction", main = "Satisfaction vs Cleanliness")
abline(lm(Guest_Satisfaction ~ Cleanliness_Rating, data = hotel), col = "red", lwd = 2)

plot(hotel$Service_Quality, hotel$Guest_Satisfaction,
     xlab = "Service Quality", ylab = "Guest Satisfaction", main = "Satisfaction vs Service Quality")
abline(lm(Guest_Satisfaction ~ Service_Quality, data = hotel), col = "red", lwd = 2)

plot(hotel$Distance_from_City_Center, hotel$Guest_Satisfaction,
     xlab = "Distance from City Center", ylab = "Guest Satisfaction", main = "Satisfaction vs Distance")
abline(lm(Guest_Satisfaction ~ Distance_from_City_Center, data = hotel), col = "red", lwd = 2)
par(mfrow = c(1, 1))

boxplot(Guest_Satisfaction ~ Loyalty_Program_Membership, data = hotel,
        names = c("Non-member", "Member"),
        main = "Guest Satisfaction by Loyalty Membership",
        ylab = "Guest Satisfaction", col = c("lightgray", "lightgreen"))
# 5. Multiple regression model
model <- lm(Guest_Satisfaction ~ Room_Price_per_Night + Cleanliness_Rating +
              Service_Quality + Distance_from_City_Center + Loyalty_Program_Membership,
            data = hotel)

summary(model)
anova(model)
# Save coefficients table
coef_table <- as.data.frame(summary(model)$coefficients)
coef_table$Term <- rownames(coef_table)
rownames(coef_table) <- NULL
coef_table <- coef_table[, c("Term", "Estimate", "Std. Error", "t value", "Pr(>|t|)")]
write.csv(coef_table, "regression_coefficients.csv", row.names = FALSE)
# 6. Regression diagnostics
par(mfrow = c(2, 2))
plot(model)
par(mfrow = c(1, 1))
# 7. Repeated train-test splits
set.seed(123)

get_metrics <- function(data, test_size, nrep = 1000) {
  n <- nrow(data)
  results <- data.frame(
    Split = character(),
    MSE = numeric(),
    Unexplained_Variation = numeric(),
    Pearson_Correlation = numeric(),
    Spearman_Correlation = numeric()
  )
  
  for(i in 1:nrep) {
    test_index <- sample(1:n, size = round(test_size * n))
    test_data <- data[test_index, ]
    train_data <- data[-test_index, ]
    
    fit <- lm(Guest_Satisfaction ~ Room_Price_per_Night + Cleanliness_Rating +
                Service_Quality + Distance_from_City_Center + Loyalty_Program_Membership,
              data = train_data)
    
    pred <- predict(fit, newdata = test_data)
    actual <- test_data$Guest_Satisfaction
    
    mse <- mean((actual - pred)^2)
    unexplained <- sum((actual - pred)^2) / sum((actual - mean(actual))^2)
    pearson_cor <- cor(actual, pred, method = "pearson")
    spearman_cor <- cor(actual, pred, method = "spearman")
    
    results <- rbind(results,
                     data.frame(
                       Split = paste0(round((1 - test_size) * 100), "-", round(test_size * 100)),
                       MSE = mse,
                       Unexplained_Variation = unexplained,
                       Pearson_Correlation = pearson_cor,
                       Spearman_Correlation = spearman_cor
                     ))
  }
  return(results)
}

results_50_50 <- get_metrics(hotel, test_size = 0.50, nrep = 1000)
results_70_30 <- get_metrics(hotel, test_size = 0.30, nrep = 1000)
results_90_10 <- get_metrics(hotel, test_size = 0.10, nrep = 1000)

all_results <- rbind(results_50_50, results_70_30, results_90_10)
write.csv(all_results, "repeated_split_metrics.csv", row.names = FALSE)
# Comparative summary table
comparative_table <- aggregate(cbind(MSE, Unexplained_Variation,
                                     Pearson_Correlation, Spearman_Correlation) ~ Split,
                               data = all_results,
                               FUN = mean)
print(comparative_table)
write.csv(comparative_table, "comparative_table.csv", row.names = FALSE)
# Standard deviations by split
sd_table <- aggregate(cbind(MSE, Unexplained_Variation,
                            Pearson_Correlation, Spearman_Correlation) ~ Split,
                      data = all_results,
                      FUN = sd)
print(sd_table)
# 8. Boxplots of performance metrics
par(mfrow = c(2, 2))
boxplot(MSE ~ Split, data = all_results, main = "Boxplot of MSE", col = "lightblue")
boxplot(Unexplained_Variation ~ Split, data = all_results, main = "Boxplot of Unexplained Variation", col = "lightgreen")
boxplot(Pearson_Correlation ~ Split, data = all_results, main = "Boxplot of Pearson Correlation", col = "lightpink")
boxplot(Spearman_Correlation ~ Split, data = all_results, main = "Boxplot of Spearman Correlation", col = "lightyellow")
par(mfrow = c(1, 1))
# 9. Important notes for interpretation
cat("\nModel significance is checked using the F-test from summary(model).\n")
cat("Each predictor is checked using the t-test and p-value in the coefficients table.\n")
cat("Lower MSE and lower unexplained variation are better.\n")
cat("Higher Pearson and Spearman correlations are better.\n")