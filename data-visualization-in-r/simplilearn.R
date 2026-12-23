y = 3+4
x = y-2

# -------------------------------------------------------------------------


x

plot(c(1,2,3),  c(3,4,5))

library(tidyverse)
install.packages("nycflights13")
library(nycflights13)
getwd()
library(dplyr)

write.csv(flights, file = 'nycflights.csv')

View(file("nycflights.csv"))
list.files(pattern = "nycflights")

df_csv = read.csv(file = "nycflights.csv", header = TRUE)
df_csv = read.csv(file = "nycflights.csv", header = FALSE)
df_csv = read.csv(file = "nycflights.csv")
View(df_csv)

# 6. Read the tab-separated text file with read.table
write.table(flights, file = "nycflights.txt", col.names = TRUE,
            sep = "\t", row.names = FALSE, quote = FALSE)
df_table = read.table(file = "nycflights.txt", header = TRUE,
                       sep = "\t", quote = "", comment.char = "",
                       stringsAsFactors = FALSE)
head(df_table)
dim(df_table)
head(df_csv)        # first 6 rows (default)
head(df_csv, 10)    # first 10 rows
tail(df_csv)        # last 6 rows

head(flights)      # the main flights table
str(flights)       # structure of the data
View(flights)      # open in a spreadsheet-style viewer (RStudio)

#Various data Structures in R. 
# Vectors, matrices, Arrays, Data frames, Lists

#import data from various sources : table, excel , csv

nycflights <- read.csv("nycflights.csv", header = TRUE)
nycflights = read.table(file = "nycflights", header = TRUE)
#read.csv(file = "data.csv", header = TRUE, sep = " ")



#write.csv(myfile, "c:\myfiles.csv")

#box plots : min , Q1, median, Q3, max


#Data Manipulation n R. 

#dply package is used to transform and summarize tabular data with rows and columns 

#selecet() - selects column vars based on their names(
#filter() - filter rows based on their values 
#arrange () - changes the ordering of the rows 
#summary () - reduces multiple values down to a single summary(
#mutate () - creates  column that are functions of existing variables

install.packages("dplyr")
library(dplyr)

install.packages("nycflights13")
library(nycflights13)

View(flights)
head(flights)


#subset dataset using filter() 

f1 <- filter(flights, month ==7)
View(f1)

f2= filter (flights, month ==7, day ==3)
f2 
View(f2)


View(filter(flights, month == 09, day==2, origin =='LGA'))


#OR 
head(flights[flights$month==9 & flights$day ==2 & flights$origin =='LGA'  ,])
#,,,, needed 

#slice() allows us to select rows by position 

slice (flights,1:5)
slice (flights, 5: 10)


#mutate() is used to add new column 

over_delay= mutate(flights, overall_delay = arr_delay- dep_delay)
over_delay
View(over_delay)
head(over_delay)



#transmutate(0 function is used to show only new column 
over_delay = transmute(flights, overall_delay = arr_delay - dep_delay)
over_delay
View(over_delay)


#summarise () used to find descriptive statistics 
summarise(flights, avg_air_time = mean(air_time, na.rm = T))
summarise(flights, tot_air_time = sum(air_time, na.rm = TRUE ))
summarise(flights, stdev_air_time = sd(air_time, na.rm = TRUE))
summarise(flights, avg_air_time = mean(air_time, na.rm = TRUE), tot_air_time = sum(air_time, na.rm = TRUE))


#group by Calculation using group_by()

#Example 1.
head(mtcars)

View(mtcars)

by_gear = mtcars |> group_by(gear)
by_gear
view(by_gear)
gear_capacity = transmute(mtcars,  gear_capacity= mean(gear))
gear_capacity
View(gear_capacity)

by_weight = mtcars |> group_by(wt)
by_weight

a= summarise(by_gear, gear1 = sum(gear), gear2 =mean(gear))

mean_cyl = summarise(group_by(mtcars, cyl), mean(gear, na.rm = TRUE))

mean_cyl

b= by_gear |> summarise(gear1= sum(gear), gear2 = mean(gear))
b


#Example 2 
head(mtcars)
by_cyl = mtcars |> group_by(cyl)
by_cyl 

by_cyl |>  summarise(
  gear = mean(gear), 
  hp  = mean (hp)
)

head(by_cyl)

#sample_n()  and sampe_frac for creating samples .... 

sample_n(flights, 15)  #gives 15 random samples 
sample_frac(flights, 0.4) #returns 40% of the total data 

#arrange() used to sort dataset 
View(arrange(flights, year, dep_time))
head(arrange(flights, desc(dep_time)))


#Usage of pipe oerator 

df = mtcars 
df 
View(df)

#nesting 

result = arrange(sample_n(filter(df, mpg>20), size =5), desc(mpg))
result
View(result)
View(arrange(sample_n(filter(df, mpg>20), size=7),desc(mpg)))                 


#multiple assignment 
a = filter(df, mpg>20)
a

b = sample_n(a, size = 5 )
b
result = arrange(b, desc(mpg))
result  

result = df |> filter(mpg> 20) |> sample_n(size = 10) |> arrange(desc(mpg))
result

df
df_mpg_hp_cycl = df |>  select(mpg, hp, cyl)
head(df_mpg_hp_cycl)

#-----Data manipulation using Tidyr------

install.packages('tidyr')
 
library('tidyr')

n= 10
View(data)
wide = data.frame(
    ID = C(1:n),
    Face.1= c(411:420),
    Face.2 = c(420: 429),
    Face.3= c(500:509)
)
View(wide)

#Gather() = Reshaping data from wide format to long format 

long = wide |>  gather(Face, ResponseTime, Face.1: Face.3)
long
View(long)

#separate() - splits a single column into multiple column_to_rownames()
long_separate = long |> separate(Face, c("Target","Number"))
View(long_separate)
