library(tidyverse)
library(tidyr)
library(dplyr)
library(rvest)   #scraps html  documents 

library(stringr)  #manipulates string 

library(tidyr)  #cleaning the strigs and other

library(lubridate)  #manipulates date and time 


url = "http://espn.go.com/nfl/superbowl/history/winners" 
url

page = read_html (url )

page 

View(page)


sb_table = html_nodes(page, 'table') 
sb = html_table(sb_table)[[1]] 
sb 
View(sb)


ncol(sb)
colnames(sb)
names(sb)
str(sb)
dim(sb)
head(sb)

typeof(sb$X1)
typeof(sb$X2)
typeof(sb$X3)
typeof(sb$X4)

str(sb)


sb = sb[c(-1,-2),]
names(sb) = c("number","date",  "site", "result")

sb= as_tibble(sb)  #as_tibble converts into data Frames 
View(sb)

sb = mutate(sb, number = 1: nrow(sb))

View(sb)

str(sb$number)

typeof(sb$number)

View(sb
)


sb= mutate(sb, date=mdy(date))
View(sb)
typeof(sb$date)
class(sb$date)
class(sb$number)

sb = separate(sb, site, c("stadium", "city", NA), sep = '[()]')
sb
View(sb)


sb = separate(sb,result,c("winner","loser"),sep=', ') 
sb
View(sb)

pattern = " \\d+$"

sb = sb |>
  separate(result, c("winner", "loser"), sep = ", ") |>
  mutate(winnerscore = as.numeric(str_extract(winner, pattern)),
         winner = gsub(pattern, "", winner),
         loserscore = as.numeric(str_extract(loser, pattern)),
         loser = gsub(pattern, "", loser))

View(sb)

# Pipe 
pattern = ' \\d+$' 
sb = sb %>%
  mutate(number=1:nrow(sb)) %>% 
  mutate(date=mdy(date)) %>% 
  separate(site,c("stadium","city",NA),sep='[()]') %>% 
  separate(result,c("winner","loser"),sep=', ') %>% 
  mutate(winnerscore=as.numeric(str_extract(winner,pattern))) %>% 
  mutate(winner=gsub(pattern,"",winner))


sb



library(tidyverse)
library(rvest)
library(lubridate)

url = "http://espn.go.com/nfl/superbowl/history/winners"

page = read_html(url)

sb_table = html_nodes(page, "table")
sb = html_table(sb_table)[[1]]

sb = sb[c(-1,-2), ]

names(sb) = c("number", "date", "site", "result")

sb = as_tibble(sb)

# Pipe and data cleaning

pattern = " \\d+$"

sb = sb %>%
  mutate(number = 1:nrow(sb)) %>%
  mutate(date = mdy(date)) %>%
  separate(site, c("stadium", "city", NA), sep = "[()]") %>%
  separate(result, c("winner", "loser"), sep = ", ") %>%
  mutate(winnerscore = as.numeric(str_extract(winner, pattern))) %>%
  mutate(loserscore = as.numeric(str_extract(loser, pattern))) %>%
  mutate(winner = gsub(pattern, "", winner)) %>%
  mutate(loser = gsub(pattern, "", loser))

View(sb)
