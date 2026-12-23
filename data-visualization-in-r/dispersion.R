library(tidyverse)

student_id  = c('s01', 'so2', 'so3','s04', 's05', 's06', 's07', 's08', 's09', 's10','s11')


travel_time = c(21, 15, 48, 18, 12, 24, 15, 20, 16,22,19)

mode =c("Bus", "Walk", "Bus", "Bike", "Walk", "Bus", "Bike", "Bus", "Walk", "Bus", "Bus")

survey =  tibble(student_id, travel_time, mode)


view(survey)
dim(survey)

#Part A Sort Ascending Order 

sorted_time = sort(survey$travel_time)
print(sorted_time)

sorted_descending = sort(survey$travel_time, decreasing = TRUE)
sorted_descending


#mean , median , mode 
summary(survey)
mean (survey$travel_time)
median(survey$travel_time)


#for mode 
mode_calculation = function(x){
  counts = table(x)
  names(counts)[counts ==max(counts)]
}


mode_calculation(survey$travel_time)

range = max(survey$travel_time)- min(survey$travel_time)
range


lower_half  = sorted_time [1:5]

lower_half = sorted_time[1: (length(sorted_time) %/% 2)]

upper_half = sorted_time[7:11]

q1 = median(lower_half)
q3 = median(upper_half)

q1
q3


iqr = q3-q1 

lower_bound = q1 -1.5* iqr #[Bessels Correction] do research  on 1.5
upper_bound = q3+ 1.5*iqr

lower_bound 
upper_bound

outliers = survey  %>% 
  filter(travel_time <lower_bound | travel_time> upper_bound)
outliers 


#part B 
#pipe |> ctrl+shift+m 

survey |>  
  count(mode, name = "frequency")

mode_calculation(survey$mode)

#part c remove the outliers and calculate mean ,median 


survey_remove = survey |> 
  filter (travel_time <= upper_bound)

survey_remove

mean (survey$travel_time); mean(survey_rem$travel_time)
median(survey$travel_time); median(survey_rem$travel_time)

#part D histogram 

ggplot(survey, aes (x = travel_time)) +
  geom_histogram(binwidth = 3, fill = "blue", colour ="red")


#Box plot for range 
ggplot(survey, aes( y = travel_time))+
  geom_boxplot(fill= "lightblue", outlier.color = "red")
      


