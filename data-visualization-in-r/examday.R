install.packages("nycflights13")

library(tidyverse)

library(nycflights13)

dim(flights)

flights
dim(flights)
nrow(flights)
ncol(flights)

names(flights)
  select(flights, year, month, day)
select(flights,year:day)
select(flights, -year)

select(flights, -(year:day))

select(flights, starts_with("sched"))

select(flights, ends_with("delay"))

select(flights, contains("arr"))

select(flights, matches(".*._*_.*"))

dim(flights)
dim(distinct(flights))

distinct(select(flights, month,day))
distinct(flights, month, day)

sat = pull(flights, sched_arr_time)

summary(sat)

select(flights, last_col())

dim(flights)
dim(distinct(flights))
distinct(select(flights, month, day))
distinct(flights, month, day)   # same as the line above

sat = pull(flights, sched_arr_time)   # a column as a vector
sat
summary(sat)

rename(flights, destination=dest, tail_num=tailnum)   # returns a copy

mutate(flights, gain=arr_delay-dep_delay, speed=distance/(air_time/60))

# keep only the new variables
transmute(flights, gain=arr_delay-dep_delay, gain_per_hour=gain/(air_time/60))
transmute(flights, distance_residual=distance-mean(distance))


slice(flights, 87:91)

#may return more than 20 rows if thre are ties
top_n(flights, 20)

filter(flights, month ==1, day ==1)

set.seed(123)
sample_n(flights, 20)

0.001*nrow(flights)   # rows expected for 0.1%
sample_frac(flights, 0.001)

arrange(flights, year, month, day)
arrange(flights, desc(arr_delay))   # descending

filter(flights, dep_time <= 600 | dep_time == 2400)



dim(distinct(flights))                  # same size as dim(flights), so there are no duplicate rows
distinct(select(flights, month, day))   # unique month/day combos (365 rows, one per date)
distinct(flights, month, day)           # same result, shorter
sat = pull(flights, sched_arr_time)  # sat is now a plain vector, not a tibble
summary(sat)                         # min, quartiles, median, mean, max
rename(flights, destination=dest, tail_num=tailnum)  # new_name = old_name
top_n(flights, 20)   
filter(flights, month==1, day==1)

view(arrange(flights, year,month))

library(tidyverse)
name = c("Nadal","Djokovic","Federer","Medvedev","Theim","Tsitsipas","Zverev","Berrettini","Bautista Agut","Monfils","Barty","Pliskova","Halep","Osaka","Svitolina","Andreescu","Bencic","Kvitova","Williams","Bertens")
rank = c(1:10,1:10)
age = c(33,32,38,23,26,21,22,23,31,33,23,27,28,22,25,19,22,29,38,28)
height = c(1.85,1.88,1.85,1.98,1.85,1.93,1.98,1.96,1.83,1.93,1.66,1.86,1.68,1.80,1.74,1.70,1.75,1.82,1.75,1.82)
weight = c(85,77,85,83,79,89,90,95,75,85,62,72,60,69,60,60,63,68,72,74)
gender = c(rep("M",10),rep("F",10))
tennis = tibble(name,rank,age,height,weight,gender)
print(tennis)
View(tennis)
summary(tennis)
colnames(tennis)

tennis[1,"name"]
tennis[1,"age"]
tennis[1,]
tennis[,"height"]
tennis$height
