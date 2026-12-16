
data<-read.csv("C:/Users/ID634/Downloads/archive/Most Streamed Artists on Spotify.csv")
data

#Limpieza de datos
#Seleccionar unicamente las 6 variables del proyecto
datos_proyecto <- data[, c("Artist", 
                           "Sex", 
                           "Primary.Genre", 
                           "Total.Streams..in.millions.", 
                           "Lead.Streams..in.millions.", 
                           "Feature.Streams..in.millions.")]
show(datos_proyecto)

##Conexión a SQL
#MYSQL-- 
install.packages("DBI")
install.packages("RMariaDB")

library("DBI")
library("RMariaDB")
#CONEXION
conexion<-dbConnect(RMariaDB::MariaDB(), #CONEXION LOCAL
  dbname="Tienda",
  host="localhost",
  port=3306,
  user="root",
  password="Aql1867422#") #CONTRASEÑA PROPIA)

##Estadistica descriptiva
# 1. Resumen descriptivo general para las 3 variables cuantitativas
library(dplyr)
datos_cuantitativos <- datos_proyecto %>%
  summarise(across(c(Total.Streams..in.millions., 
                     Lead.Streams..in.millions., 
                     Feature.Streams..in.millions.),
                   list(
        Media     = ~mean(.x, na.rm = TRUE),
        Mediana   = ~median(.x, na.rm = TRUE),
        Desv_Std  = ~sd(.x, na.rm = TRUE),
        Varianza  = ~var(.x, na.rm = TRUE),
        Min       = ~min(.x, na.rm = TRUE),
        Max       = ~max(.x, na.rm = TRUE),
        IQR       = ~IQR(.x, na.rm = TRUE)
      ),
      .names = "{.col}_{.fn}"))

show(datos_cuantitativos)

### Graficas
### Grafico de barras con el top 10 artistas con mas reproducciones (Total streams)
library(dplyr)
top10<- datos_proyecto%>%
  arrange(desc(Total.Streams..in.millions.))%>%
slice(1:10)
library(ggplot2)
ggplot(top10, aes(x = reorder(Artist, Total.Streams..in.millions.), y = Total.Streams..in.millions., 
                  fill = Sex)) +
  geom_bar(stat = "identity")+
coord_flip()

### Grafico de barras con el top 10 artistas con mas reproducciones en merito propio (Lead streams)
library(dplyr)
top10Lead_Streams<- datos_proyecto%>%
  arrange(desc(Lead.Streams..in.millions.))%>%
  slice(1:10)
library(ggplot2)
ggplot(top10Lead_Streams, aes(x = reorder(Artist, Lead.Streams..in.millions.), 
                              y = Lead.Streams..in.millions., 
                  fill = Sex)) +
  geom_bar(stat = "identity")+
  coord_flip()+
  labs(title="Top 10 artistas por merito propio",
       x= "Artista",
       y= "Lead Streams (Millones)",
  fill= "Sexos/Categoria")+
  theme_bw()

### Grafico de barras con el top 10 artistas con mas reproducciones en colaboraciones (Feature streams
library(dplyr)
top10Feature<- datos_proyecto%>%
  arrange(desc(Feature.Streams..in.millions.))%>%
  slice(1:10)
library(ggplot2)
ggplot(top10Feature, aes(x = reorder(Artist, Feature.Streams..in.millions.), 
                                 y = Feature.Streams..in.millions., 
                              fill = Sex)) +
  geom_bar(stat = "identity")+
  coord_flip()+
  labs(title="Top 10 artistas por colaboraciones",
       x= "Artistas",
       y= "Lead Streams (Millones)",
       fill= "Sexos/Categoria")+
  theme_classic()

### Grafico de barras para saber que genero es el que tiene mas reproducciones
library(dplyr)
top15_primary.genre<- datos_proyecto%>%
  group_by(Primary.Genre)%>%
  summarise(Total_Streams= sum(Total.Streams..in.millions., na.rm = TRUE))%>%
  arrange(desc(Total_Streams))%>%
  slice(1:15)
show(top15_primary.genre)
library(ggplot2)
ggplot(top15_primary.genre, aes(x = reorder(Primary.Genre, Total_Streams), 
                                y = Total_Streams,
                                fill = Primary.Genre)) +
  geom_bar(stat = "identity")+
  labs(title = "Top 15 Generos Musicales Reproducidos",
       x= "Genero Musical",
       y= "Total Streams (Millones)")+
  theme_minimal()+
  coord_flip()
#Filtros para ver el genero y el total de reproducciones del top 10 de artistas
library(dplyr)
top10 %>%
  select(Artist, Primary.Genre, Total.Streams..in.millions.)

### Diagrama de cajas por sexo/categoria (boxplot)
#La razon de esta grafica es para ver la distribucion global de los artistas relacionadas a su sexo
# install.packages("ggplot2")
library(ggplot2)

### Basic box plot
library(ggplot2)
options(scipen = 999)                   #Quita los exponenciales del eje y
ggplot(datos_proyecto, aes(x=Sex,y=Total.Streams..in.millions., fill=Sex)) + 
  geom_boxplot(alpha = 0.5,             # Transparencia
               color = "black",         # Color del borde
               outlier.colour = "red")+ # Color atípicos
  labs(title= "Distribución de reproducciones por Sexo",
       x= "Sexo del artista",
       y= "Total Streams (Millones)")+
  theme_minimal()                       #Tema visual

#Filtro para observar dentro de cada grupo del sexo cuales son los 5 artistas que sobresalen
#Top 5 mujeres que sobresalen en reproducciones en colaboracion
library(dplyr)
top5_mujeres <- datos_proyecto %>%
  filter(Sex == "Female") %>%
  arrange(desc(Total.Streams..in.millions.)) %>%
  slice_head(n= 5)

top5_mujeres %>%
  select(Artist, Primary.Genre, Total.Streams..in.millions.)

#Top 5 hombres que sobresalen en reproducciones
top5_hombres <- datos_proyecto %>%
  filter(Sex == "Male") %>%
  arrange(desc(Total.Streams..in.millions.)) %>%
  slice_head(n= 5)

top5_hombres %>%
  select(Artist, Primary.Genre, Total.Streams..in.millions.)

#Top 5 grupos que tienen mas reproducciones
top5_grupos <- datos_proyecto %>%
  filter(Sex == "Mixed") %>%
  arrange(desc(Total.Streams..in.millions.)) %>%
  slice_head(n= 5)

top5_grupos %>%
  select(Artist, Primary.Genre, Total.Streams..in.millions.)

### Basic box plot de reproducciones por colaboraciones
library(ggplot2)
options(scipen = 999)                   #Quita los exponenciales del eje y
ggplot(datos_proyecto, aes(x=Sex,y=Feature.Streams..in.millions., fill=Sex)) + 
  geom_boxplot(alpha = 0.5,             # Transparencia
               color = "black",         # Color del borde
               outlier.colour = "red")+ # Color atípicos
  labs(title= "Distribución de reproducciones de colaboración por Sexo",
       x= "Sexo del artista",
       y= "Feature Streams (Millones)")+
  theme_minimal()                       #Tema visual

#Filtro para observar dentro de cada grupo del sexo cuales son los 5 artistas que sobresalen
#Top 5 mujeres que sobresalen en reproducciones en colaboracion
library(dplyr)
top5_mujeres_colab <- datos_proyecto %>%
  filter(Sex == "Female") %>%
  arrange(desc(Feature.Streams..in.millions.)) %>%
  slice_head(n= 5)

top5_mujeres_colab %>%
  select(Artist, Primary.Genre, Total.Streams..in.millions.)

#Top 5 hombres que sobresalen en reproducciones en colaboracion
top5_hombres_colab <- datos_proyecto %>%
  filter(Sex == "Male") %>%
  arrange(desc(Feature.Streams..in.millions.)) %>%
  slice_head(n= 5)

top5_hombres_colab %>%
  select(Artist, Primary.Genre, Feature.Streams..in.millions.)

#Top 5 grupos que tienen mas reproducciones en colaboración
top5_grupos_colab <- datos_proyecto %>%
  filter(Sex == "Mixed") %>%
  arrange(desc(Feature.Streams..in.millions.)) %>%
  slice_head(n= 5)

top5_grupos_colab %>%
  select(Artist, Primary.Genre, Feature.Streams..in.millions.)

#### Histograma de las reproducciones totales
####Histograma con curva de densidad de los streams totales
library(ggplot2)
hist(datos_proyecto$Total.Streams..in.millions., 
     prob = TRUE,
     main = "Histograma con curva de densidad de Streams totales",
     xlab = "Total Streams (Millones)",
     ylab = "Densidad",
     col = "lightgreen",
     border = "black")
lines(density(datos_proyecto$Total.Streams..in.millions.), col = "black", lwd = 2)

#### Histograma con curva de densidad de Lead_Streams
library(ggplot2)
hist(datos_proyecto$Lead.Streams..in.millions., 
     prob = TRUE,
     main = "Histograma con curva de densidad de Lead Streams",
     xlab = "Lead Streams (Millones)",
     ylab = "Densidad",
     col = "steelblue",
     border = "black")
lines(density(datos_proyecto$Lead.Streams..in.millions., na.rm = TRUE), col = "darkblue", lwd = 2)

#### Histograma con curva de densidad de Feature_Streams
library(ggplot2)
hist(datos_proyecto$Feature.Streams..in.millions., 
     prob = TRUE,
     main = "Histograma con curva de densidad de Feature Streams",
     xlab = "Feature Streams (Millones)",
     ylab = "Densidad",
     col = "coral",
     border = "black")
lines(density(datos_proyecto$Feature.Streams..in.millions., na.rm = TRUE), col = "darkgreen", lwd = 2)

####Histograma de reproducciones por categoria de sexo en Lead Streams
#Facet_wrap= divide un grafico en varios subgraficos segun su categoria
library(ggplot2)
ggplot(datos_proyecto, aes(x = Lead.Streams..in.millions., fill = Sex)) +
  geom_histogram(bins = 30, color = "black", alpha = 0.7) +
  facet_wrap(~ Sex, ncol = 1, scales = "free_y") +
  labs(title = "Distribución de Lead Streams por Categoría",
       x = "Lead Streams (Millones)",
       y = "Número de Artistas") +
  theme_minimal()

####Histograma de reproducciones por categoria de sexo en Feature Streams
#Facet_wrap= divide un grafico en varios subgraficos segun su categoria
library(ggplot2)
ggplot(datos_proyecto, aes(x = Feature.Streams..in.millions., fill = Sex)) +
  geom_histogram(bins = 30, color = "black", alpha = 0.7) +
  facet_wrap(~ Sex, ncol = 1, scales = "free_y") +
  labs(title = "Distribución de Feature Streams por Categoría",
       x = "Feature Streams (Millones)",
       y = "Número de Artistas") +
  theme_minimal()


#Grafico de dispersion por grupos de sexo
# install.packages("ggplot2")
library(ggplot2)
ggplot(datos_proyecto, aes(x = Lead.Streams..in.millions., y = Feature.Streams..in.millions., color = Sex)) +
  geom_point(alpha= 0.7, size= 2.5)+
  labs (title= "Grafico de Dispersion por Grupo",
        subtitle= "Lead Streams vs Feature Streams",
        x= "Lead Streams (Millones)" ,
        y= "Feature Streams (Millones",
        color= "Sexo/Categoria")+
  theme_minimal()
  




##### Regresion lineal
summary(regresion)
regresion<-lm(Total.Streams..in.millions.~Lead.Streams..in.millions.,data= datos_proyecto) #Colocar el nombre de la BD
#Ecuacion del modelo 
#Y= B0+B1*X
#Y (Variable a predecir): Total_Streams
#X (Variable explicativa): Lead_Streams
#b0 (Intersección o punto de partida): El valor de (Intercept)
#b1 (Pendiente o cambio): El valor asociando a la variable Lead.Streams..in.millions.
#Total_streams= 2.672+1.162*Lead_streams

##### Regresion lineal de total_streams con Lead_streams
summary(regresion)
regresionLead<-lm(Total.Streams..in.millions.~Lead.Streams..in.millions.,data= datos_proyecto)
coef(regresion)
predict(regresion)
plot(datos_proyecto$Lead.Streams..in.millions.,datos_proyecto$Total.Streams..in.millions.,
     pch=19,
     col="purple",
     xlab="Total_Streams",
     ylab="Lead_Streams",
     main="Correlación entre Total_Streams y Lead_Streams")
abline(regresion,col="red",lwd=2)

##### Predicciones de total streams con Lead streams
# 1. Modelo de regresión simple
modelo_lead <- lm(Total.Streams..in.millions. ~ Lead.Streams..in.millions., data = datos_proyecto)

# 2. Definir los 5 escenarios de prueba para Lead Streams (en millones)
escenarios_lead <- data.frame(Lead.Streams..in.millions. = c(2500, 5000, 10000, 30000, 60000))

# 3. Calcular las 5 predicciones
predicciones_lead <- predict(modelo_lead, newdata = escenarios_lead, interval = "confidence")

# 4. Mostrar los resultados en consola
tabla_lead <- cbind(escenarios_lead, predicciones_lead)
print(tabla_lead)


##### Regresion lineal de total_streams con Feature_streams
summary(regresion)
regresionFeature1<-lm(Feature.Streams..in.millions.~Total.Streams..in.millions.,data= datos_proyecto)
coef(regresion)
predict(regresion)
plot(datos_proyecto$Total.Streams..in.millions.,datos_proyecto$Feature.Streams..in.millions.,
     pch=19,
     col="pink",
     xlab="Total_Streams",
     ylab="Feature_Streams",
     main="Correlación entre Total_Streams y Feature_Streams")
abline(regresionFeature1,col="steelblue",lwd=2)

##### Predicciones de total streams con feature streams
# 1. Modelo de regresión simple
modelo_feature <- lm(Total.Streams..in.millions. ~ Feature.Streams..in.millions., data = datos_proyecto)

# 2. Definir los 5 escenarios de prueba para Lead Streams (en millones)
escenarios_feature1 <- data.frame(Feature.Streams..in.millions. = c(100, 500, 1000, 5000, 10000))

# 3. Calcular las 5 predicciones
predicciones_feature <- predict(modelo_feature, newdata = escenarios_feature1, interval = "confidence")

# 4. Mostrar los resultados en consola
tabla_feature <- cbind(escenarios_feature1, predicciones_feature)
print(tabla_feature)

#cor(m)
##### Regresion multiple
regresion_m<-lm(Total.Streams..in.millions.~Lead.Streams..in.millions.
                + Feature.Streams..in.millions.,data= datos_proyecto)
summary(regresion_m)

install.packages("scatterplot3d")
library(scatterplot3d)
s3d <- scatterplot3d(x = datos_proyecto$Lead.Streams..in.millions.,
                     y = datos_proyecto$Feature.Streams..in.millions.,
                     z = datos_proyecto$Total.Streams..in.millions.,
                     pch = 19, color = "royalblue",
                     xlab = "Lead Streams",
                     ylab = "Feature Streams",
                     zlab = "Total Streams",
                     main = "Plano de Regresión Múltiple 3D")

###### ANOVA 1: Comparación de Total_Streams por Sexo/Categoría
anova_sexo <- aov(Total.Streams..in.millions. ~ Sex, data = datos_proyecto)
summary(anova_sexo)

##### ANOVA 2: Comparación de Total_Streams por Género Musical Principal
anova_genero <- aov(Total.Streams..in.millions. ~ Primary.Genre, data = datos_proyecto)
summary(anova_genero)

#####ANOVA con transformacion logaritmica (IA)
# 1. Crear la variable en escala logarítmica
datos_proyecto$log_Total <- log(datos_proyecto$Total.Streams..in.millions.)

# 2. Ejecutar el ANOVA con la variable transformada
anova_genero_log <- aov(log_Total ~ Primary.Genre, data = datos_proyecto)
summary(anova_genero_log)

anova_sexo_log <- aov(log_Total ~ Sex, data = datos_proyecto)
summary(anova_sexo_log)
