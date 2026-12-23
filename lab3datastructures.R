#3 major data strutures 
''---> Vector
---> List 
---> Data frames 
''

vector_1 = c ("Ram", "Hari", 1)
typeof(vector_1)

x = c(TRUE, 1, 1)
typeof(x)
typeof(1)
typeof(TRUE)

priority= c ( TRUE, 1L, 23.5, "Ram")
priority2= c ( TRUE, 1L, 23.5)

 x= c(1,2,3)
 typeof(x)
 class(x)
 y = x*2
 print(y)
 
name =c("RAm")
typeof(name)

 a = c(3,1,4,1,5,5,5)
 b = c(1,6,1,8,0)
 a+b
 people = c("Djokovic", "Federer", "Thiem", "Zverev", "Barty", "Kenin", "Halep", "Muguruza")
 print(people)

 numbers = c(10, 20, 30, 40)
 numbers[2]
 
 numbers = c(10, 20, 30, 40)
 numbers[numbers > 20]
 
 numbers = c(10, 20, 30, 40)
 numbers[-1]
 # To find the odd numbers between 1 to 20
 odds = seq(1,20,2)
 print(odds)
 
 vowels = c("a","e","i","o","u")
 print(vowels[1])
 print(length(vowels))
 print(vowels[length(vowels)])
 print(vowels[2:4])
 print(vowels[c(1,3,5)])
 print(vowels[10]) #NA
 
 
 even = seq(2,20,2)
 print(even)
 
 shoe_sizes = c(5.5, 11, 7, 8, 4)
 filter = c(TRUE, FALSE, FALSE, FALSE, TRUE)
 print(shoe_sizes[filter])
 shoe_is_small = (shoe_sizes < 6)
 print(shoe_is_small)
 print(shoe_sizes[shoe_is_small])
 print(shoe_sizes[shoe_sizes > 6])
 
 named_list  = list(
   "name" =" Rupesh",
   salary = 200000, 
   position = "Teacher", 
   is_active  = TRUE
 )
 
 typeof(named_list)
 typeof(named_list[1])
 typeof(named_list[[1]])

 person = list(
   first_name = "Ada",
   job = "Programmer",
   salary = 100000,
   carparking_permit = TRUE
 )
 
 print(person)
 names(person)
 person$first_name
 person$job
 person$first_name
 
 person[["salary"]]
 
 animals = list("Aardvark" ,"Baboon","Camel")
 print(animals)
 animals[1]
 animals[[1]]
 is.list(animals)
 is.list(animals[1])
 is.list(animals[[1]])
 
 
 x = list("Ujjwal", "Sandip", "sandesh")
 print(x)
 
 y = list(name= "softwarica", estd = 2001, streams = 3)
 print(y)
  
 z= list("salan", "siddhartha" , "sandiss")
 
 nested_list  = list(x,z)
 print(nested_list)
 
 person <- list(
   name = "Rupesh",
   age = 21,
   education = list(
     degree = "BSc AI",
     university = "Coventry University"
   )
 )
 
 print(person)
 
 x <- c(10, 20, list(30, 40))
 
 x <- c(10, 20, 30)       # vector
 y <- list(10, "Hello", TRUE)  # list