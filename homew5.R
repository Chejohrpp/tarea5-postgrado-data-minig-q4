getwd()
setwd("C:/Users/sergi/OneDrive/Documentos/USAC/data mining/arboldecision/Tarea5")
library(readxl)
data <- read_excel("base-de-datos-violencia-intrafamiliar-ano-2024_v3.xlsx")
install.packages(c("rpart","rpart.plot"))

library(rpart)
library(rpart.plot)

tree <- rpart(VIC_EST_CIV ~
                AGR_EST_CIV+
                VIC_ESCOLARIDAD+
                VIC_GRUPET+
                AGR_GURPET,
                data = data, method="class"
              )
rpart.plot(tree, type = 2, extra=0, under = TRUE, fallen.leaves = TRUE, box.palette = "BuGn",
           main="idk fr", cex = 0.5)

tree2 <- rpart(LEY_APLICABLE~
                 AGR_SEXO+
                 AGR_EST_CIV+
                 AGR_GURPET,
              data = data, method="class"
)
rpart.plot(
  tree2,
  type = 4,           
  extra = 0,      
  under = TRUE,
  box.palette = "BuGn",
  shadow.col = "gray",
  main = "Predicción de Ley Aplicable",
  cex = 0.6
)


person <- data.frame (
  AGR_SEXO=c(1),
  AGR_EST_CIV = c(1),
  AGR_GURPET = c(2)
)
result <- predict(tree2, person, type = "prob")
result


person1 <- data.frame (
  AGR_SEXO=c(1),
  AGR_EST_CIV = c(2),
  AGR_GURPET = c(2)
)
result1 <- predict(tree2, person1, type = "prob")
result1

person2 <- data.frame (
  AGR_SEXO=c(1),
  AGR_EST_CIV = c(3),
  AGR_GURPET = c(1)
)
result2 <- predict(tree2, person2, type = "prob")
result2

person3 <- data.frame (
  AGR_SEXO=c(1),
  AGR_EST_CIV = c(4),
  AGR_GURPET = c(4)
)
result3 <- predict(tree2, person3, type = "prob")
result3


person4 <- data.frame (
  AGR_SEXO=c(1),
  AGR_EST_CIV = c(4),
  AGR_GURPET = c(3)
)
result4 <- predict(tree2, person4, type = "prob")
result4

person5 <- data.frame (
  AGR_SEXO=c(1),
  AGR_EST_CIV = c(3),
  AGR_GURPET = c(2)
)
result5 <- predict(tree2, person5, type = "prob")
result5

##for fun only
tree3 <- rpart(VIC_REL_AGR~
                 VIC_EST_CIV+
                 AGR_EST_CIV+
                 VIC_GRUPET+
                 AGR_GURPET,
               data = data, method="class"
)
rpart.plot(tree3, type = 2, extra=0, under = TRUE, fallen.leaves = TRUE, box.palette = "BuGn",
           main="cual es la relacion entre la victima y el agresor", cex = 0.5)
