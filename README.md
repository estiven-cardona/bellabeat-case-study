# 📊 Bellabeat Case Study — Google Data Analytics  
**Autor:** Jonatan Estiven Cardona Vélez  
**Herramientas:** R, tidyverse, ggplot2  
**Dataset:** FitBit Fitness Tracker Data (Kaggle)

---

## 1. 📘 Descripción del proyecto  
Este proyecto forma parte del *Google Data Analytics Certificate* y tiene como objetivo analizar datos de dispositivos inteligentes para comprender patrones de actividad, sueño y gasto calórico de los usuarios.

El análisis se centra en cómo Bellabeat —una empresa de tecnología enfocada en la salud femenina— puede aprovechar estos datos para mejorar su estrategia de marketing y producto.

---

## 2. 🎯 Objetivo del análisis  
- Identificar patrones de uso en actividad física, sueño y calorías.  
- Detectar relaciones entre pasos, actividad y gasto calórico.  
- Proponer recomendaciones basadas en datos para mejorar la experiencia del usuario.

---

## 3. 🗂️ Estructura del proyecto  

```
bellabeat-case-study/
│
├── data/
│   ├── (datasets originales)
│   └── clean/
│       └── bellabeat_merged.csv
│
├── outputs/
│   ├── pasos_diarios.png
│   ├── relacion_pasos_calorias.png
│   ├── sueño_vs_actividad.png
│   └── informe_final_bellabeat.pdf
│
├── Proyecto_Bellabeat.R
├── Documentos_Bellabeat_dataset.Rproj
└── README.md
```

---

## 4. 🔍 Proceso de análisis (R)

### **4.1 Importación y limpieza**
- Unificación de datasets diarios, de sueño y actividad.  
- Conversión de fechas, eliminación de duplicados y estandarización de columnas.  
- Creación del dataset final: `bellabeat_merged.csv`.

### **4.2 Análisis exploratorio**
- Distribución de pasos diarios.  
- Relación entre pasos y calorías.  
- Comparación entre minutos activos y minutos dormidos.

### **4.3 Visualizaciones**
Los gráficos generados incluyen:

- **Pasos diarios**  
- **Relación pasos vs calorías**  
- **Sueño vs actividad**

Todos disponibles en la carpeta `outputs/`.

---

## 5. 📈 Hallazgos principales

- Los usuarios más activos tienden a quemar significativamente más calorías.  
- La mayoría de usuarios no alcanza los 10.000 pasos diarios recomendados.  
- Existe una relación inversa entre minutos intensos y minutos dormidos.  
- Los patrones de actividad muestran picos entre semana y caídas los fines de semana.

---

## 6. 💡 Recomendaciones para Bellabeat

- Implementar **recordatorios inteligentes** para aumentar la actividad diaria.  
- Crear **retos semanales** para motivar a los usuarios a alcanzar metas de pasos.  
- Ofrecer **insights personalizados** sobre la relación entre sueño y actividad.  
- Desarrollar **notificaciones predictivas** basadas en hábitos del usuario.

---

## 7. 🛠️ Cómo reproducir el análisis

1. Clonar este repositorio:  
   ```bash
   git clone https://github.com/estiven-cardona/bellabeat-case-study.git
   ```
2. Abrir el archivo `Proyecto_Bellabeat.Rproj` en RStudio.  
3. Ejecutar el script `Proyecto_Bellabeat.R`.  
4. Los gráficos y el informe se generarán en la carpeta `outputs/`.

---

## 8. 📬 Contacto  
**LinkedIn:** https://www.linkedin.com/in/estiven-velez-484716364/  
**Email:** estiven0918@gmail.com 
