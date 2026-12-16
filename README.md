# Analisis-Estadistico-Spotify-RStudio
- Análisis estadístico y modelado predictivo del consumo en Spotify mediante SQL y RStudio (Regresión Múltiple, ANOVA con transformación logarítmica e intervalos de confianza).

# Análisis Estadístico y Modelado Predictivo del Consumo en Spotify
- Proyecto de Ciencia de Datos enfocado en identificar y cuantificar los factores que determinan el éxito comercial (*Total Streams*) de los artistas en Spotify, evaluando el impacto del catálogo propio (*Lead Streams*), las colaboraciones (*Feature Streams*) y variables categóricas como el género musical y el sexo del artista.

# Objetivos del Proyecto
- Exploración de Datos (EDA): Analizar la distribución y asimetría de las reproducciones en la plataforma mediante métricas robustas y visualizaciones.
- Inferencia Estadística: Determinar si existen diferencias significativas en el volumen de reproducción según el género musical y el sexo del artista.
- Modelado Predictivo: Construir y comparar modelos de regresión lineal simple y múltiple para proyectar reproducciones globales e intervalos de confianza al 95%.
# Tecnologías y librerías utilizadas
- Lenguaje y entorno: R y RStudio
- Base de datos: SQL (MariaDB / MySQL) para estructuración, consultas e integración relacional de los datos.
- Manipulación y transformación de datos: `dplyr`, `tidyverse` (transformaciones logarítmicas para normalización de valores extremos).
- Visualización estadística: `ggplot2`, gráficos base en R (histogramas con curvas de densidad, diagramas de dispersión con líneas de ajuste y visualizaciones 3D).
- Modelado estadístico y predictivo: `stats` (`lm` para regresión lineal simple y múltiple, `aov` para ANOVA de un factor, `TukeyHSD` para comparaciones múltiples y `predict` para intervalos de confianza).

# Flujo de trabajo (Pipeline analítico)
1. Integración y preparación: Conexión relacional desde SQL hacia RStudio, validación de tipos de datos y aplicación de transformaciones logarítmicas para mitigar el sesgo positivo extremo.
2. Análisis Exploratorio: Cálculo de métricas robustas y comparación visual de distribuciones entre *Lead Streams* y *Feature Streams*.
3. Inferencia Estadística: Ejecución de pruebas ANOVA y análisis de Tukey HSD para evaluar la incidencia del género musical y el sexo en el acumulado global.
4. Modelado Predictivo: Ajuste de modelos de regresión lineal simple y múltiple ($Total \sim Lead + Feature$), corrigiendo la distorsión del intercepto y simulando escenarios con intervalos de confianza al 95%.
