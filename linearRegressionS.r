#Rgression between a dependent Y and independent X variable 

#The independent variable is predictor variable and dependent variable is a response variable 

#Type ofstatistical analysis taht attempts to show the relationship between twon varaibles 
#LR creates a predictive model on any data, showing trends in data. 
#The model is found by using the least square method 

#residual = Ya-Yp

#predicting the revenue using linear Regression 

Y = m1*x1+ m2*x2+ m3*x3+c

# sales  = read.csv("C:\Users\Rupes\Downloads\sample-marketing.csv")

# This error happens because R treats \U as a special Unicode escape character.

# In Windows file paths, use double backslashes (\\) or forward slashes (/)
library(ggplot2)
sales <- read.csv("C:/Users/Rupes/Downloads/sample-marketing.csv")

sales 
View(sales)

summary(sales)
plot(sales$impressions, type='s')

ggplot(sales)+
  geom_point(aes(x=spend,y= impressions))+
  labs(x="Independent x spend", y ="Dependent Y Impressions")
head(sales)
plot(sales)


#split data into training and test data
nrow(sales)  # 100
1:100
0.7 * 100
# 70
sample(1:100, 70)  #Randomly selects 70 row numbers from the available 100 rows.
index = sample(1:nrow(sales), 0.7 *nrow(sales))

set.seed(123)
train  = sales[index, ]
test = sales [-index, ]
nrow(train)
nrow(test)

nrow(train) + nrow(test)

head(train)
head(test)


set.seed(2)

index = sample(1: nrow(sales), 0.7* nrow(sales))
train = sales[index, ]
test = sales [-index, ]
install.packages("rsample")
library(rsample)

set.seed(123)
split = initial_split(sales,  prop = 0.7)
train = training(split)
test= testing(split)

install.packages("caTools")
library(caTools)
split = sample.split(sales, SplitRatio = 0.7)
split
View(split)

train  = subset(sales, split ="TRUE")
test = subset(sales, split = "FALSE")
test
View(train)
View(test)

#create the model 
Model = lm(revenue ~. -date, data= train)
summary(Model)
View(Model)

#prediction 
pred = predict(Model, test)
pred

# Create model without date
Model = lm(revenue ~. - date, data = train)

# Predict using testing data
pred = predict(Model, newdata = test)

# View predictions
pred


#commands in order 
library(rsample)

set.seed(123)

split = initial_split(sales, prop = 0.7)

train = training(split)
test = testing(split)

Model = lm(revenue ~ . - date, data = train)

pred = predict(Model, newdata = test)

comparison = data.frame(
  Actual = test$Revenue,
  Predicted = pred
)

head(comparison)

# 1. Load package
library(rsample)

# 2. Set random seed
set.seed(123)

# 3. Split dataset
split <- initial_split(sales, prop = 0.7)

# 4. Create training and testing data
train <- training(split)
test <- testing(split)

# 5. Train model
Model <- lm(revenue ~ paid + organic + social, data = train)

# 6. Check model
summary(Model)

# 7. Make predictions
pred <- predict(Model, newdata = test)

# 8. Compare actual and predicted revenue
comparison <- data.frame(
  Actual = test$revenue,
  Predicted = pred
)

# 9. Display results
head(comparison)

colnames(sales)
str(sales)
formula(Model)

sales$channel <- as.factor(sales$channel)
sales$campaign <- as.factor(sales$campaign)
library(rsample)
library(rsample)

set.seed(123)

split <- initial_split(sales, prop = 0.7)

train <- training(split)
test <- testing(split)
Model <- lm(revenue ~ channel + campaign + impressions +
              clicks + spend + conversions, data = train)
pred <- predict(Model, newdata = test)


#Error came in upper model from date features so here is the runnabel with no error 

# MARKETING DATA ANALYSIS - LINEAR REGRESSION


# 1. Load dataset
sales <- read.csv("C:/Users/Rupes/Downloads/sample-marketing.csv")

# 2. Explore dataset
head(sales)
str(sales)
summary(sales)
colSums(is.na(sales))

# 3. Remove rows containing missing values
sales <- na.omit(sales)

# 4. Convert channel into a factor
sales$channel <- as.factor(sales$channel)

# 5. Remove date and campaign columns
# Date can create unseen levels in random train/test splits.
# Campaign can also contain categories missing from training data.
sales$date <- NULL
sales$campaign <- NULL

# 6. Split data into training and testing sets
set.seed(123)

index <- sample(1:nrow(sales), size = floor(0.7 * nrow(sales)))

train <- sales[index, ]
test <- sales[-index, ]

# 7. Train the linear regression model
Model <- lm(revenue ~ channel + impressions +
              clicks + spend + conversions,
            data = train)

# 8. Display model summary
summary(Model)

# 9. Predict revenue using test data
pred <- predict(Model, newdata = test)

# 10. Compare actual and predicted revenue
comparison <- data.frame(
  Actual = test$revenue,
  Predicted = as.numeric(pred)
)

head(comparison)

# 11. Calculate model performance
MAE <- mean(abs(comparison$Actual - comparison$Predicted))

MSE <- mean((comparison$Actual - comparison$Predicted)^2)

RMSE <- sqrt(MSE)

R2 <- 1 - sum((comparison$Actual - comparison$Predicted)^2) /
  sum((comparison$Actual - mean(comparison$Actual))^2)

# 12. Display evaluation results
cat("Mean Absolute Error:", MAE, "\n")
cat("Mean Squared Error:", MSE, "\n")
cat("Root Mean Squared Error:", RMSE, "\n")
cat("R-squared:", R2, "\n")

# 13. Visualize actual vs predicted revenue
plot(comparison$Actual,
     comparison$Predicted,
     main = "Actual vs Predicted Revenue",
     xlab = "Actual Revenue",
     ylab = "Predicted Revenue",
     pch = 19)

abline(0, 1, col = "red", lwd = 2)

# 14. Save predictions
write.csv(comparison,
          "marketing_predictions.csv",
          row.names = FALSE)

test = read.csv("C:/Users/Rupes/Downloads/sample-marketing.csv")
test

head(cars)
str(cars)
plot(cars$speed, cars$dist)
plot(test$revenue, type = "l", lty = 1.8, col ="red")
lines(pred, type="l", col="blue")
sales

#finding accuracy 
rmse = sqrt(mean(sales$revenue)^2)
plot(rmse, color = "red")
View(rmse)
RMSE <- sqrt(mean((comparison$Actual -
                     comparison$Predicted)^2))


# MARKETING DATA ANALYSIS USING LINEAR REGRESSION

# 1. Load the dataset

sales <- read.csv("C:/Users/Rupes/Downloads/sample-marketing.csv")

# 2. Explore the dataset

head(sales)
str(sales)
summary(sales)
colnames(sales)

# 3. Check for missing values

colSums(is.na(sales))

# 4. Remove rows with missing values in required columns

required <- c("impressions", "clicks", "spend",
              "conversions", "revenue")

sales <- sales[complete.cases(sales[, required]), ]

# 5. Split data into training and testing sets

set.seed(123)

index <- sample(
  seq_len(nrow(sales)),
  size = floor(0.7 * nrow(sales))
)

train <- sales[index, ]
test <- sales[-index, ]

# Check the number of observations

nrow(train )

nrow(test)

# 6. Build the Multiple Linear Regression Model

model = lm (
  revenue ~impressions+clicks+spend+conversions, 
  data = train
)

# 7. Display model summary

summary(model)

# 8. Predict revenue using testing data

pred <- predict(model, newdata = test)
pred
# 9. Compare actual and predicted values

comparison = data.frame(
  Actual = test$revenue,
  Predicted = as.numeric(pred)
)

head(comparison)

# 10. Evaluate model performance

# Mean Absolute Error
MAE = mean(abs(comparison$Actual - comparison$Predicted))

# Mean Squared Error
MSE = mean((comparison$Actual - comparison$Predicted)^2)

# Root Mean Squared Error
RMSE <- sqrt(MSE)

# R-squared on testing data
R2 = 1 - sum((comparison$Actual - comparison$Predicted)^2) /
  sum((comparison$Actual - mean(comparison$Actual))^2)

# Display evaluation results

cat("MAE:", MAE, "\n")
cat("MSE:", MSE, "\n")
cat("RMSE:", RMSE, "\n")
cat("R-squared:", R2, "\n")

# 11. Visualize Actual vs Predicted Revenue

plot(
  comparison$Actual,
  comparison$Predicted,
  main = "Actual vs Predicted Revenue",
  xlab = "Actual Revenue",
  ylab = "Predicted Revenue",
  
)

abline(a = 0, b = 1, lwd = 6)

# 12. Residual Analysis

residuals <- comparison$Actual - comparison$Predicted

hist(
  residuals,
  main = "Distribution of Residuals",
  xlab = "Residuals",
  ylab = "rup Frequency"
)

# 13. Save prediction results

write.csv(
  comparison,
  "marketing_predictions.csv",
  row.names = FALSE
)
getwd()
# END OF PROGRAM
summary(sales)
colnames(sales)
colSums(is.na(sales))
required <- c("impressions", "clicks", "spend",
              "conversions", "revenue")
correlation_analysis= cor(sales$spend, sales$revenue)
plot(correlation_analysis)


# CORRELATION ANALYSIS

# 1. Select numerical columns

numeric_data <- sales[, c(
  "impressions",
  "clicks",
  "spend",
  "conversions",
  "revenue"
)]

# 2. Calculate correlation matrix

cor_matrix <- cor(numeric_data)

# Display correlation matrix

print(cor_matrix)

# 3. Visualize correlation matrix

heatmap(
  cor_matrix,
  main = "Marketing Data Correlation Matrix",
  col = heat.colors(78),
  symm = TRUE
)


