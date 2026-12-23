library(tidyverse)

name = c (" Ram", "Sita", "gita",1,TRUE,1+4i,2L)

first_name = c("Ram", "Sita",12)

last_name = c("Sharma","Rawat","Humagain")

Age = c(23,25,40)

dataset1 = tibble(first_name, last_name, Age)
print(dataset1)

typeof(dataset1)
# Top 10 Male and Female Tennis players, as at 20 January 2020

library(tidyverse)
name = c("Nadal","Djokovic","Federer","Medvedev","Theim","Tsitsipas","Zverev","Berrettini","Bautista Agut","Monfils","Barty","Pliskova","Halep","Osaka","Svitolina","Andreescu","Bencic","Kvitova","Williams","Bertens")
rank = c(1:10,1:10)
age = c(33,32,38,23,26,21,22,23,31,33,23,27,28,22,25,19,22,29,38,28)
height = c(1.85,1.88,1.85,1.98,1.85,1.93,1.98,1.96,1.83,1.93,1.66,1.86,1.68,1.80,1.74,1.70,1.75,1.82,1.75,1.82)
weight = c(85,77,85,83,79,89,90,95,75,85,62,72,60,69,60,60,63,68,72,74)
gender = c(rep("M",10),rep("F",10))
tennis = tibble(name,rank,age,height,weight,gender)
print(tennis)


dim(tennis)
ncol(tennis)
nrow(tennis)











