# An-lisis-Estadistico-Spotify-RStudio
- Análisis estadístico y modelado predictivo del consumo en Spotify mediante SQL y RStudio (Regresión Múltiple, ANOVA con transformación logarítmica e intervalos de confianza).

# Análisis Estadístico y Modelado Predictivo del Consumo en Spotify
- Proyecto de Ciencia de Datos enfocado en identificar y cuantificar los factores que determinan el éxito comercial (*Total Streams*) de los artistas en Spotify, evaluando el impacto del catálogo propio (*Lead Streams*), las colaboraciones (*Feature Streams*) y variables categóricas como el género musical y el sexo del artista.

# Objetivos del Proyecto
- Exploración de Datos (EDA): Analizar la distribución y asimetría de las reproducciones en la plataforma mediante métricas robustas y visualizaciones.
- Inferencia Estadística: Determinar si existen diferencias significativas en el volumen de reproducción según el género musical y el sexo del artista.
- Modelado Predictivo: Construir y comparar modelos de regresión lineal simple y múltiple para proyectar reproducciones globales e intervalos de confianza al 95%.
* 
# Stack Tecnológico
- Base de Datos: SQL (MariaDB / MySQL) para gestión, estructuración e integración relacional de los datos.
- Análisis y Modelado: R y RStudio (`stats`, `ggplot2`, `dplyr`).
- Técnicas Aplicadas: 
  - Estadística descriptiva (Mediana, IQR) y análisis de distribuciones (Histogramas y curvas de densidad).
  - ANOVA de un factor con transformación logarítmica y pruebas *post-hoc* de Tukey HSD.
  - Regresión Lineal Simple y Regresión Lineal Múltiple.
  - Predicciones puntuales con Intervalos de Confianza al 95%.

* `/scripts`: Código fuente en R (`.R`) con limpieza, pruebas ANOVA, regresiones y predicciones.
* `/plots`: Visualizaciones exportadas (histogramas, regresiones y gráficos 3D).
* `Reporte_Final.pdf`: Documentación completa e interpretación estadística de resultados.
