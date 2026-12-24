dev.off()
# ggplot() is a function, ggplot2 is a package, and plotly is another package.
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

#stacked bar chart is a type of bar chart where multiple categories are combined (stacked0 inside a single bar to show the total and thecontribution of each category. 
https://miro.medium.com/v2/resize:fit:1100/format:webp/1*xdNTRjIXcKmVn0mPIEZHsA.png
ggplot(mpg) +
  geom_bar(aes(x =class , fill = factor(cyl)), position = position_dodge(preserve = 'single'))

#scatter plot is 2- dimensional data visualizatioin that uses points to graph the values of 2 diffeerent variables, oneon  x- axis and another on y-axis 

#histogram is a visual representatioin of the distributioin of a dataset 
# allows you to easily see where a relativelly large amount of data is located
# find where there is very little data 
#find output possible outliers 

#pie chart for different products and units sold 
x=c(33, 44,70 , 110)
labels  = c("soap", "Detergent" , "oil", "shampoo")

#plot the chart 
pie(x, labels)
pie(x , labels, main = "city pie chart",  col = rainbow(length(x)))

piepercent = round(100*x/sum(x),1)
# pie(x, labels = piepercent, main = "city pie chart rupesh", col = rainbow(length(x)))
pie(
  x,
  labels = labels,
  main = "City Pie Chart",
  col = rainbow(length(x))
)

pie(
  x,
  labels = paste(labels, piepercent, "%"),
  col = rainbow(length(x)),
  main = "Product Sales"
)

legend("topright", c("soap", "shampoo", "oil", "grocery"), cex = 0.8, fill = rainbow(length(x)))

#3d piechart 
#get the library 
install.packages("plotrix")
library(plotrix)

x = c(33, 45, 70, 110)
lbl = c("soap", "detergent", "oil", "shampoo")

#plot the chart 
pie3D(x, labels = lbl, explode = 0.1, main = "pie chart of countries ")

library(plotrix)

x <- c(33, 45, 70, 110)

lbl <- c("Soap", "Detergent", "Oil", "Shampoo")

pie3D(
  x,
  labels = lbl,
  explode = 0.1,
  main = "3D Pie Chart of Products",
  col = rainbow(length(x))
)
graphics.off()

library(plotrix)

x   <- c(33, 45, 70, 110)
lbl <- c("Soap", "Detergent", "Oil", "Shampoo")

par(mar = c(1, 1, 2, 1))

pie3D(x,
      labels = paste0(lbl, "\n", round(x / sum(x) * 100), "%"),
      explode = 0.1,
      theta = 1,          # viewing angle (0.5 to 1.2 works well)
      radius = 1,
      height = 0.15,      # thickness of the pie
      labelcex = 0.9,
      main = "3D Pie Chart",
      col = rainbow(length(x)))

#create data for the graph 
v = c(9, 13, 21, 8, 36, 22, 21, 41, 33, 19)

hist(v, xlab = "Weight", col ="green", border = "red", xlim = c(0,47), ylim = c(0,5), breaks = 6)
data('airquality')
airquality

#plot to scatter plots 
 #plot a graph bet ozone and wind values 
plot (airquality$Ozone, airquality$Wind)
plot (airquality$Ozone, airquality$Wind, color ='red')
plot (airquality$Ozone, airquality$Wind, type = 'b', col='blue') #histogram
plot (airquality$Ozone, airquality$Wind, type = 'h', col='blue') #histogram

plot(airquality)

#assign  labels to the plot 
plot(airquality$Ozone, type='h', xlab ='ozone concentration', ylab ='No of instances', main = "ozone labels in NewYork city", color="green")
plot(airquality$Ozone, xlab ='ozone concentration', ylab ='No of instances', main = "ozone labels in NewYork city", color="green")

#histogram 
hist(airquality$Solar.R, xlab = "airLab", ylab = "Freq")

Temperature = airquality$Temp
hist(Temperature)

#Histogram with labels 
h= hist(Temperature, ylim = c(0,40))
text(h$mids, h$counts, labels = h$counts, adj = c(0.5, -0.5))

#Histogram with labels 
h = hist(Temperature, ylim = c(0,40))
text(h$mids, h$counts,  labels= h$counts, adj =c(0.5, -0.5))

#histogram with non-unifrom width 
hist(Temperature, 
     main = "maximum daily temperature at La Guardia Airport", 
     xlim = c(50,100), 
     xlab ="Temperature in degrees Fahrenheit", 
     col ="chocolate", 
     border="brown", 
     breaks = c(55,60,70,75,80,100))

#Boxplot
boxplot(airquality$Solar.R)
library(ggplot2)

# ggplot select the dataset 
# aes() = defines variables for the graph. 
#geom_boxplot() = creates the box plot 
# + adds another graphical layers 
# with ggplot(dataset) + add aes(y = variables name here solar.R)
ggplot(airquality) +
  geom_boxplot(aes(y = Solar.R))+
                 labs(
                   title = "Box plot of solar radiation", 
                   x="Months",
                   y = "solar radiation"
                 )

#multiple boxplots 
boxplot(airquality[1:4], main="multiple Box plots ", col = rainbow(4))

#using  ggplot2 library to analyse  mtcars dataset 
install.packages("ggplot2")
attach(mtcars)  #attach(mtcars) allows you to access the columns of the mtcars dataset directly without repeatedly writing mtcars$.

p1 =ggplot(mtcars, aes(factor(cyl), mpg))+geom_boxplot()
p1+geom_boxplot()
p1+geom_boxplot() + coord_flip()

p1 + geom_boxplot(aes( fill= factor(cyl)))


#create  factors  with value labels 

mtcars$gear = factor(mtcars$gear, levels = c(3,4,5),
                     labels = c("3gears", "4gears", "5gears"))

mtcars$am = factor(mtcars$am, levels = c(0,1), 
                   labels =  c("Automatic", "manual"))


mtcars$cyl = factor(mtcars$cyl, levels = c(4,6,8),
                    labels = c("4cyl", "6cyl", "8cyl"))

#scatter plots 
ggplot(data = mtcars, mapping = aes(x = wt, y = mpg,)) +
  geom_point(colour = "black")+
  xlab("Weight")+
  ylab('mileage')

ggplot(data = mtcars, mapping = aes(x = wt, y = mpg,size =qsec, color= as.factor(cyl))) +
  geom_point(colour = "black")

#visualization using mpg dataset
ggplot2::mpg
View(ggplot2::mpg
)

#bar plot 
ggplot(data = ggplot2::mpg, aes(class)) +geom_bar()


#stacked bar
ggplot(data = ggplot2::mpg, aes(class)) +geom_bar(aes(fill = drv))


#dodge  position = "dodge" is used to place bars side by side      instead of stacking them on top of each other.
ggplot(data = ggplot2::mpg, aes(class)) +geom_bar(aes(fill = drv), position = "dodge")

ggplot(data = ggplot2::mpg)+
  geom_point(mapping = aes(x= displ, y = hwy, color = class))


#using plotly library 
install.packages("plotly")
library(plotly)

plotly is an R package used to create interactive graphs.

Unlike ordinary static graphs, Plotly graphs allow users to:
  - Zoom in and out.
- Hover over points to see values.
- Move around the graph.
- Hide or show data categories.
- Interact with charts.

plot_ly(
  data = mtcars,
  x = ~mpg,
  y = ~hp,
  type = "scatter",
  mode = "markers"
)


library(plotly)
p <- ggplot(mtcars, aes(x = mpg, y = hp)) +
  geom_point()


library(plotly)

p <- plot_ly(
  data = mtcars,
  x = ~hp,
  y = ~wt,
  type = "scatter",
  mode = "markers",
  marker = list(
    size = 10,
    color = "red",
    line = list(color = "black")
  )
)

p

p2 = plot_ly(data = mtcars, x = ~hp, y  = ~wt, color =~hp, size = ~hp)
p2
