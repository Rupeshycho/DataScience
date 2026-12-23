#joins or merge in R 
#joins are done on the basis of VALUES not column

#Types of joins in R 

### ---LEFT JOIN 
###---- RIGHT JOIN 
###--- INNER JOIN 
### ----FULL JOIN 
### --- SEMI JOIN AND ANTI JOIN

#LIBRARY(TIDYVERSE)

library(tidyverse)

data1 = data.frame(ID = 1:2,
                   x1 = c("a1", "a2"), 
                   stringsAsFactors = FALSE)

data2 = data.frame(ID = 2:3, 
                   x2 = c("b1", "b2"), 
                   stringsAsFactors = FALSE)

data1
data2


#joins are dplyr

##Inner join 

inner_join(data1, data2, by = "ID")


left_join(data1, data2, by = "ID")
right_join(data1, data2, by = "ID")


#both rows and column grows 
full_join(data1, data2, by = "ID")


#semi_join(data1, data2, by = c("ID" = "SN"))

#works from first parameter eg data1 only 
semi_join(data1, data2, by = "ID")
semi_join(data2,data1, by ="ID")



#uncommon in both 
anti_join(data1,data2, by="ID")































