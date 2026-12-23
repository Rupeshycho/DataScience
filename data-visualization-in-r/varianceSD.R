
library(tidyverse)



waits <- tibble(
  
  shop = rep(c("X", "Y", "Z"), each = 8),
  
  minutes = c(4, 5, 6, 5, 4, 6, 5, 5,      # Shop X
              
              2, 9, 3, 8, 5, 6, 4, 3,      # Shop Y
              
              1, 12, 2, 10, 3, 9, 1, 2)    # Shop Z
  
)
waits




# 1 & 2: built-in and manual calculations in one table
# 4: population versions added too
stats <- waits %>%
  group_by(shop) %>%
  summarise(
    n          = n(),
    mean       = mean(minutes),
    variance   = var(minutes),
    sd         = sd(minutes),
    var_manual = sum((minutes - mean(minutes))^2) / (n() - 1),
    sd_manual  = sqrt(sum((minutes - mean(minutes))^2) / (n() - 1)),
    pop_var    = sum((minutes - mean(minutes))^2) / n(),
    pop_sd     = sqrt(sum((minutes - mean(minutes))^2) / n())
  )
stats


# 3: check manual matches built-in
stats %>%
  mutate(
    var_match = near(variance, var_manual),
    sd_match  = near(sd, sd_manual)
  ) %>%
  select(shop, var_match, sd_match)

stats


library(ggplot2)

ggplot(waits, aes(x = shop, y = minutes)) +
  
  # Show individual waiting times
  geom_jitter(width = 0.1, size = 2) +
  
  # Show mean and 1 SD
  stat_summary(
    fun.data = mean_sdl,
    fun.args = list(mult = 1),
    geom = "pointrange",
    color = "red",
    size = 0.8
  ) +
  
  # Add title and labels
  labs(
    title = "Waiting Time Comparison by Shop",
    x = "Shop",
    y = "Waiting Time (minutes)"
  ) +
  
  theme_minimal()