dev.off()

#Data visualization
#r suppportsa variety of funcns anddata vis packages to build interactive vosuals for EDA

#plot() = generic funciton ffor plottingr objects 
#barplot() = plot data using rect. bartlett.test(
#hist() = to create histograms 
#boxplot() = it is used to represent data in the form of quartiles 

#ggplot()=  this package enables the users to create sophisticated visuualizations with little code using the grammar of graphics 
#plotly() = it creates interactive web-based graphs via the open source javascript graphing library plotly.js  v


install.packages("datasets")     #install a package
installed.packages("datasets")   #List installed packages 


#base graphics 
library(MASS)
plot(UScereal$sugars, UScereal$calories)
title("plot(UScereals$sugars, UScereal$calories)")
x=  UScereal$sugars
y = UScereal$calories
library(grid)

#grid graphics
pushViewport(plot(viewport())

#grid Graphics 
pushViewport(plotViewport())
pushViewport(dataViewport(x,y))
grid.rect()
grid.xaxis()
grid.yaxis()
grid.points(x,y)
grid.text("Uscereal$calories", x  = unit(-3, "lines"), rot = 90)
grid.text("UScereal$sugars", y = unit(-3, "lines"), rot = 0)
grid.text("Uscereal$sugars", y = unit(-3, "lines"), rot = 0 )
popViewport(2)
#ggplot 2 = grammmar of graphics 

#pie chart for different products and units sold

#bar chart shows discrete categories and the heights are proportional to measured values 


#ggplot is a data vis package for creating graphics in R. it's also a method for decomposing complex graphsinto logical subunits . 
#ggplot2 is a part ofo tidyverse  which is an ecosystem of package designed with sommon APIS 
# it takes teach component of graph- axes , scales, colors, objects and build graphs 
# modify or flexibiility and user - friendly 
#when components are unspecified, ggplot uses sensible defaults 
#ggplot uses geoms or geometric objects to form the basis of different types of  graphs
# geom_bar for bar plots 
# geom_line for line graphs 
# geom_points for scatter plots 
# geom_boxplot for box plot 
# geom_quantile forcontinuous x 
# geom_violin for richer display of distribution 
# geom_jitter for small data 

#aex(x = class ) parameter in geom_bar funciton 

library(ggplot2)
head(mpg, n =10)
str(mpg)
install.packages("tidyverse")
library(tidyverse)

ggplot(mpg) +geom_bar(aes(x = class))
ggplot(mpg) + geom_bar(aes(x = class, fill = drv))

#linegraph is a type of graph that displays  info as a series of data points  connected by a straight lines segements 
library(tidyverse)
# filter the data we need

Tree_1 = filter(Orange, Tree ==1)

#graph the data 
ggplot (Tree_1) +
  geom_line(aes(x = age, y = circumference ))

            