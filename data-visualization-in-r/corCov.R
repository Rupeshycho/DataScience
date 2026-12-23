#correlation and covariance

library(tidyverse)

student_data = data.frame(
  study_hours = c(2,3,4,5,6),
  exam_marks = c(40,50,60,70,80)
  
)
student_data

covariance = cov(student_data$study_hours, student_data$exam_marks)
covariance

correlation = cor(student_data$study_hours, student_data$exam_marks)
correlation
ggplot(student_data, aes(x= study_hours, y = exam_marks))+
  geom_point(color ="red", size = 2)+
  geom_smooth(method = "lm", se= FALSE)

sup_data = data.frame(
  product_price = c(10,20,30,40,50),
  units_sold = c(100,80,60,40,20)
  
)

sup_data  
sup_covariance = cov(sup_data$product_price, sup_data$units_sold)
sup_covariance

sup_correlation = cor(sup_data$product_price, sup_data$units_sold)
sup_correlation

ggplot(sup_data, aes(x=product_price, y = units_sold))+
  geom_point(size= 3, color="orange")+
  geom_smooth(method="lm", se=FALSE) 