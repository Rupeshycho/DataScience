install.packages("nycflights13") 

library(nycflights13)
library(tidyverse)

data(package = "nycflights13")

data(package = "tidyverse")

#View is done in datasets 
view("airlines")

View(airlines)
View(airports)

View(flights)
View(planes)
View(weather)

flights %>%                             # start with the flights 
  filter(dep_delay>0) %>%               # find only the delays 
  group_by(carrier) %>%                 # group by airline (carrier) 
  summarise(num_delay=n()) %>%          # count the observations 
  left_join(airlines,by="carrier") %>%  # join by common key 
  filter(num_delay==max(num_delay)) %>% # find most delayed 
  select(name)                          # select the airline


flights %>%                             # start with the flights 
  group_by(carrier) %>%                 # group by airline (carrier) 
  summarise(num_delay=n()) %>%          # count the observations 
  left_join(airlines,by="carrier") %>%  # join by common key 
  filter(num_delay==max(num_delay)) %>% # find most delayed 
  select(name)                          # select the airline


flights %>%                             # start with the flights 
  filter(dep_delay>0) %>%               # find only the delays 
  
  

  
flights %>%                             # start with the flights 
  filter(dep_delay>0) %>%               # find only the delays 
  group_by(carrier) %>%                 # group by airline (carrier) 
  summarise(num_delay=n()) %>%          # count the observations 
  left_join(airlines,by="carrier") %>%  # join by common key 
  filter(num_delay==max(num_delay)) %>% # find most delayed 
  select(name)                          # select the airline


flights %>% 
  group_by(dest) %>% 
  summarise(mean_delay=mean(arr_delay, na.rm=TRUE)) %>% 
  filter(mean_delay==min(mean_delay, na.rm=TRUE)) %>% 
  left_join(airports,by=c("dest"="faa")) %>% 
  select(name) 

#by negative values of arr_delay. 
flights %>% 
  group_by(dest) %>% 
  summarise(mean_delay=mean(arr_delay)) 


flights %>% 
  group_by(dest) %>% 
  summarise(mean_delay=mean(arr_delay, na.rm=TRUE)) 

flights %>% 
  group_by(dest) %>% 
  summarise(mean_delay=mean(arr_delay, na.rm=TRUE)) %>% 
  filter(mean_delay==min(mean_delay, na.rm=TRUE)) 

flights %>% 
  group_by(dest) %>% 
  summarise(mean_delay=mean(arr_delay, na.rm=TRUE)) %>% 
  filter(mean_delay==min(mean_delay, na.rm=TRUE)) %>% 
  left_join(airports,by=c("dest"="faa")) 

flights %>% 
  group_by(dest) %>% 
  summarise(mean_delay=mean(arr_delay, na.rm=TRUE)) %>% 
  filter(mean_delay==min(mean_delay, na.rm=TRUE)) %>% 
  left_join(airports,by=c("dest"="faa")) %>% 
  select(name)