library(tidyverse)

dataset = mpg # mpg is a pre build data-set in R (Miles per gallon )
print(dataset)

view(dataset)
dim(dataset)
ncol(dataset)
nrow(dataset)
ggplot(dataset, aes(x = displ, y = cyl))+
  geom_point()
  
ggplot(dataset, aes(x = cty, y = hwy))+
  geom_point()

ggplot(dataset, aes(x = trans, y =hwy))+
  geom_point()
