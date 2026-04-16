# ============================================================
# 1. CARGA DE LIBRERÍAS Y CONFIGURACIÓN DEL ENTORNO
# ============================================================
# Estas librerías permiten manipular datos, trabajar con fechas
# y crear visualizaciones de alta calidad.
library(tidyverse)
library(lubridate)

# Confirmamos que estamos dentro del proyecto correcto.
# Si abriste el archivo .Rproj adecuado, esta ruta será la carpeta del proyecto.
getwd()

# Listamos los archivos disponibles para verificar que los CSV están accesibles.
list.files()

# ============================================================
# 2. IMPORTACIÓN DE LOS DATOS ORIGINALES
# ============================================================
# Cargamos los datasets proporcionados por Fitbit. Cada uno contiene
# información complementaria sobre actividad física, sueño y peso.
daily_activity    <- read_csv("dailyActivity_merged.csv")
sleep_day         <- read_csv("sleepDay_merged.csv")
weight_log        <- read_csv("weightLogInfo_merged.csv")
daily_steps       <- read_csv("dailySteps_merged.csv")
daily_intensities <- read_csv("dailyIntensities_merged.csv")
daily_calories    <- read_csv("dailyCalories_merged.csv")

# ============================================================
# 3. INSPECCIÓN INICIAL DE LA ESTRUCTURA DE LOS DATOS
# ============================================================
# Revisamos la estructura de cada dataset para entender sus variables,
# tipos de datos y posibles inconsistencias.
glimpse(daily_activity)
glimpse(sleep_day)
glimpse(weight_log)
glimpse(daily_steps)
glimpse(daily_intensities)
glimpse(daily_calories)

# ============================================================
# 4. DETECCIÓN DE VALORES FALTANTES Y DUPLICADOS
# ============================================================
# Identificamos valores NA y filas duplicadas, ya que afectan la calidad
# del análisis y pueden distorsionar estadísticas y visualizaciones.
colSums(is.na(daily_activity))
colSums(is.na(sleep_day))
colSums(is.na(weight_log))
colSums(is.na(daily_steps))
colSums(is.na(daily_intensities))
colSums(is.na(daily_calories))

sum(duplicated(daily_activity))
sum(duplicated(sleep_day))
sum(duplicated(weight_log))
sum(duplicated(daily_steps))
sum(duplicated(daily_intensities))
sum(duplicated(daily_calories))

# Eliminamos duplicados para garantizar que cada registro represente un día real.
daily_activity    <- daily_activity %>% distinct()
sleep_day         <- sleep_day %>% distinct()
weight_log        <- weight_log %>% distinct()
daily_steps       <- daily_steps %>% distinct()
daily_intensities <- daily_intensities %>% distinct()
daily_calories    <- daily_calories %>% distinct()

# ============================================================
# 5. LIMPIEZA Y ESTANDARIZACIÓN DE FECHAS E IDENTIFICADORES
# ============================================================
# Convertimos todas las fechas al mismo formato y estandarizamos el ID
# como carácter para evitar problemas en las uniones.
daily_activity <- daily_activity %>%
  mutate(
    Id = as.character(Id),
    ActivityDate = mdy(ActivityDate)
  ) %>%
  rename(Date = ActivityDate)

sleep_day <- sleep_day %>%
  mutate(
    Id = as.character(Id),
    SleepDay = mdy_hms(SleepDay)
  ) %>%
  mutate(Date = as_date(SleepDay)) %>%
  select(-SleepDay)

weight_log <- weight_log %>%
  mutate(
    Id = as.character(Id),
    Date = mdy_hms(Date)
  ) %>%
  mutate(Date = as_date(Date))

# ============================================================
# 6. INTEGRACIÓN DE LOS DATASETS
# ============================================================
# Unimos los datasets para obtener una vista completa del comportamiento
# diario de cada usuaria: actividad + sueño + peso.
activity_sleep <- daily_activity %>%
  left_join(sleep_day, by = c("Id", "Date"))

activity_sleep_weight <- activity_sleep %>%
  left_join(weight_log, by = c("Id", "Date"))

# Revisamos la estructura final del dataset consolidado.
glimpse(activity_sleep_weight)

# ============================================================
# 7. CREACIÓN DE CARPETAS Y GUARDADO DEL DATASET LIMPIO
# ============================================================
# Creamos una estructura ordenada para almacenar datos procesados.
dir.create("data", showWarnings = FALSE)
dir.create("data/clean", showWarnings = FALSE)

# Guardamos el dataset unificado para futuras etapas del análisis.
write_csv(activity_sleep_weight, "data/clean/bellabeat_merged.csv")

# ============================================================
# 8. ANÁLISIS EXPLORATORIO INICIAL (EDA)
# ============================================================
# Este análisis permite identificar patrones generales antes de aplicar
# técnicas más avanzadas.

# Estadísticas descriptivas globales
summary(activity_sleep_weight)

# ------------------------------------------------------------
# Distribución de pasos diarios
# ------------------------------------------------------------
ggplot(activity_sleep_weight, aes(x = TotalSteps)) +
  geom_histogram(binwidth = 1000, fill = "steelblue", color = "white") +
  labs(title = "Distribución de pasos diarios",
       x = "Pasos",
       y = "Frecuencia")

# ------------------------------------------------------------
# Distribución de calorías quemadas
# ------------------------------------------------------------
ggplot(activity_sleep_weight, aes(x = Calories)) +
  geom_histogram(binwidth = 100, fill = "darkgreen", color = "white") +
  labs(title = "Distribución de calorías quemadas",
       x = "Calorías",
       y = "Frecuencia")

# ------------------------------------------------------------
# Distribución de minutos dormidos
# ------------------------------------------------------------
ggplot(activity_sleep_weight, aes(x = TotalMinutesAsleep)) +
  geom_histogram(binwidth = 30, fill = "purple", color = "white") +
  labs(title = "Distribución de minutos dormidos",
       x = "Minutos dormidos",
       y = "Frecuencia")

# ------------------------------------------------------------
# Relación entre pasos y calorías
# ------------------------------------------------------------
ggplot(activity_sleep_weight, aes(x = TotalSteps, y = Calories)) +
  geom_point(alpha = 0.5, color = "orange") +
  labs(title = "Relación entre pasos y calorías",
       x = "Pasos",
       y = "Calorías")

# ------------------------------------------------------------
# Relación entre sueño y actividad
# ------------------------------------------------------------
ggplot(activity_sleep_weight, aes(x = TotalMinutesAsleep, y = TotalSteps)) +
  geom_point(alpha = 0.5, color = "red") +
  labs(title = "Sueño vs Actividad",
       x = "Minutos dormidos",
       y = "Pasos")

