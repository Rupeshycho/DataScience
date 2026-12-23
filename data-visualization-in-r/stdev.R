library(tidyverse)
scores = tibble(
   class = rep(c("A", "B"), each = 5 ),
   score = c(70,72,68,71,69,50,90, 60,80,70))

score_calculation = scores |> 
  mutate(
    mean_score = mean(score),
    deviation= score - mean_score, 
    sq_dev = deviation^2
  )

score_calculation <- scores |> 
  group_by(class) |> 
  transmute(
    mean_score = mean(score),
    deviation = score - mean_score,
    sq_dev = deviation^2
  )
score_calculation

score_calculation |> 
  group_by(class) |> 
  summarise(
    sum_deviation = sum(deviation), 
    sum_sq_dev = sum(sq_dev)
  )

results <- scores |> 
  group_by(class) |> 
  summarise(
    n = n(),
    mean = mean(score),
    sample_var_manual = sum((score - mean(score))^2) / (n() - 1),
    sample_sd_manual = sqrt(sample_var_manual),
    sample_var_R = var(score),
    sample_SD_R = sd(score)
  )

print(results)

print(results)

ggplot(scores, aes(x = class, y = score, colour = class))+ 
  geom_jitter(width = 0.1, size = 4)+
  stat_summary(fun = mean, geom = "point",  
               shape = 85, size = 10 , color = "green")



