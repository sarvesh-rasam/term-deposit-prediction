# Term Deposit Subscription Prediction
# Author: Sarvesh Rasam
# Purpose: Predict term deposit subscriptions using logistic regression in R
# Dataset: Proprietary term.xlsx (not included, contact for access)

library(readxl)
library(dplyr)
library(caret)
library(car)
library(ggplot2)

data <- read_excel("data/term.xlsx")
summary(data)

##Data Cleaning --------------
data %>% filter(data$age > 95)
data <- data[!(data$age > 95),]
summary(data$marital_status)
data <- data[!is.na(data$marital_status),]


##Data Preparation
data <- data %>% mutate_if(is.character,as.factor)
levels(data$subscribed)

##Visualisations
#Relationship between age and subcription
ggplot(data, aes(x = age, fill = subscribed)) + 
  geom_histogram(binwidth = 5, position = "identity") +
  labs(title = "Distrubution of Age among Subscribtions", x = "Age", y = "Count") +
  theme_minimal()

#Relationship between campaign and subscription
ggplot(data, aes(x = subscribed, y = campaign)) + 
  geom_boxplot(fill = "cyan", color = "darkblue") + 
  labs(title = "Boxplot of Campaign by Subscription", x = "Subscribed", y = "Campaign") +
  theme_minimal()

#Relationship between poutcome and subcriptions
ggplot(data,aes(x = poutcome, fill = subscribed)) + 
  geom_bar(position = "fill") + 
  labs(title = "Bar Plot of Previous Outcome and Subscribed",
       x = "Previous Outcome",
       y = "Proportion",
       fill = "Subscribed") + 
  theme_minimal()

##Measures of Association between hypothesis variables
cor.test(data$age,as.numeric(data$subscribed), method= "pearson")
cor.test(data$campaign,as.numeric(data$subscribed), method= "pearson")
cor.test(data$cons_conf_idx, as.numeric(data$subscribed), method = "pearson")
chisq.test(data$contact_method, data$subscribed, correct= FALSE)
chisq.test(data$poutcome, data$subscribed, correct= FALSE)


##Split the data --------------
set.seed(40426973)
index <- createDataPartition(data$subscribed, p=0.8, list = FALSE)
train <- data[index,] # 80%
test <- data[-index,] # 20%

##Training the models
# Training Model 1
formula_1 <- subscribed ~ age + contact_method + campaign + poutcome

model_1 <- glm(formula_1, data = train, family = "binomial")

summary(model_1)

# Model 1 Accuracy and results
pred_1 <- predict(model_1, test, type = "response")
class_pred_1 <- as.factor(ifelse(pred_1 > .5, "yes", "no"))
postResample(class_pred_1, test$subscribed)

# Training Model 2
formula_2 <- subscribed ~ age + contact_method + campaign + poutcome + emp_var_rate + cons_price_idx

model_2 <- glm(formula_2, data = train, family = "binomial")

summary(model_2)

# Model 2 Accuracy and results
pred_2 <- predict(model_2, test, type = "response")

class_pred_2 <- as.factor(ifelse(pred_2 > .5, "yes", "no"))

postResample(class_pred_2, test$subscribed)


# Training Model 3
formula_3 <- subscribed ~ age + contact_method + campaign + poutcome + emp_var_rate + cons_price_idx + cons_conf_idx

model_3 <- glm(formula_3, data = train, family = "binomial")

summary(model_3)

## Assessing the best model R Square
logisticPseudoR2s <- function(LogModel) {
  dev <- LogModel$deviance 
  nullDev <- LogModel$null.deviance 
  modelN <- length(LogModel$fitted.values)
  R.l <-  1 -  dev / nullDev
  R.cs <- 1- exp ( -(nullDev - dev) / modelN)
  R.n <- R.cs / ( 1 - ( exp (-(nullDev / modelN))))
  cat("Pseudo R^2 for logistic regression\n")
  cat("Hosmer and Lemeshow R^2  ", round(R.l, 3), "\n")
  cat("Cox and Snell R^2        ", round(R.cs, 3), "\n")
  cat("Nagelkerke R^2           ", round(R.n, 3),    "\n")
}

logisticPseudoR2s(model_1)
logisticPseudoR2s(model_2)
logisticPseudoR2s(model_3)


##Checking the odd ratio of best model
exp(model_3$coefficients)

##Checking confidence interval of best model
exp(confint(model_3))

##Asumption Checking for the best model
train$predictedProbabilities <- fitted(model_3)
head(data.frame(train$predictedProbabilities, train$subscribed))


##Analysing the Residual for the best model
train$standardisedResiduals <- rstandard(model_3)
sum(train$standardisedResiduals > 1.96)
View(train)

#Checking for Influential  cases
train$cook <- cooks.distance(model_3)
sum(train$cook > 1)

#Checking for Multicollinearity
vif(model_3)

# Log interaction infringement
data$logCampInt <- log(data$campaign) * data$campaign

formula_li <- subscribed ~ age + contact_method + campaign + poutcome + emp_var_rate + cons_price_idx + cons_conf_idx  + logCampInt
model_li <- glm(formula_li, data = data, family = "binomial")
summary(model_li)

# Model 3 Accuracy and results
pred_3 <- predict(model_3, test, type = "response")
class_pred_3 <- as.factor(ifelse(pred_3 > .5, "yes", "no"))
postResample(class_pred_3, test$subscribed)
confusionMatrix(class_pred_3, test$subscribed)
