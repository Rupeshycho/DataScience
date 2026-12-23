#Download the data 

download.file("https://cmu-lib.github.io/os-workshops/reproducible-research/data/interviews_plotting.csv",
              "data_output/interviews_plotting.csv", mode = "wb")


interviews_plotting<- read_csv("data_output/interviews_plotting.csv")

#ggplot objects 
#<DATA> %>%
#  ggplot(aes(<MAPPINGS>))+ 
#  <GEOM_FUNCTION>()

interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items)) + 
  geom_point()


?geom_jitter  #show documentation 



#jittr
set.seed(1)

interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items)) + 
  geom_jitter(width = 0.1,
              height = 0.1)

#transparency 
set.seed(1)  # to get the same jitter pattern every time after re-running the code. 
interviews_plotting %>% 
  ggplot(aes(x = no_membrs, y = number_items))+
  geom_jitter(width = 0.1,
              height = 0.1,
              alpha = 0.5 , 
              color = "darkgreen")
#alpha co ntrols the amount of transparency (0 to 1)


interviews_plotting %>% 
  ggplot(aes(x = no_membrs,  y = number_items))+ 
  geom_point(alpha = 0.5, color = "blue")


#point size 

interviews_plotting %>% 
  ggplot(aes(x = no_membrs,  y = number_items, color = village))+ 
  geom_count()


#BoxPlot 
interviews_plotting %>% 
  ggplot(aes(x = respondent_wall_type, y = rooms))+ 
  geom_boxplot()

interviews_plotting %>% 
  ggplot(aes(x = respondent_wall_type, y = rooms, color = village))+ 
  geom_boxplot()

#combine Plots 
interviews_plotting %>% 
  ggplot(aes(x = respondent_wall_type, y = rooms))+ 
  geom_boxplot() +
  geom_jitter(width = 0.1,
              height = 0.1,
              alpha = 0.5 , 
              color = "darkgreen")

interviews_plotting %>% 
  ggplot(aes(x = respondent_wall_type, y = rooms))+ 
  geom_violin()+ geom_boxplot()+geom_jitter()+geom_point()

#Bar plot 
interviews_plotting %>% 
  ggplot(aes(x = respondent_wall_type))+
  geom_bar(aes(fill = village), position = "dodge")

#Bar plot 
interviews_plotting %>% 
  ggplot(aes(x = respondent_wall_type))+
  geom_bar(aes(fill = village), position =position_dodge(width = 1.1))

percent_wall_type <- interviews_plotting %>%
  filter(respondent_wall_type != "cement")  %>%
  count(village, respondent_wall_type) %>%
  group_by(village) %>%
  mutate(percent = (n/sum(n)) * 100) %>% 
  ungroup()

percent_wall_type <- interviews_plotting %>%
  filter(respondent_wall_type != "cement")  %>%
  count(village, respondent_wall_type) %>%
  group_by(village) %>%
  mutate(percent = (n/sum(n)) * 100) %>%
  ungroup()


percent_wall_type %>% 
  ggplot(aes(x = village, y = percent, fill = respondent_wall_type))+
  geom_bar(stat = "identity", position = "dodge") 


#labeks 

percent_wall_type %>% 
  ggplot(aes(x = village, y = percent, fill = respondent_wall_type))+
  geom_bar(stat = "identity", position = "dodge")+
  labs(title = "proportion of wall type by village",
       x = "VILLAGE", 
       y = "percentAGE")


#faceting 
percent_wall_type %>% 
  ggplot(aes(x = respondent_wall_type, y = percent, fill = village))+
  geom_bar(stat = "identity", position = "dodge")+
  labs(title = "proportion of wall type by village",
       x = "VILLAGE", 
       y = "percentAGE")+
  facet_wrap( ~village)+
  theme_classic()














