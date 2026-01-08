# Exploratory Data Analysis (EDA) Project: MySQL (World Layoffs)

## Descripción
Este proyecto consiste en un Análisis Exploratorio de Datos (EDA) profundo sobre un dataset ya limpio de despidos globales. El objetivo es identificar tendencias, patrones de mercado y los mayores impactos económicos durante el periodo 2020-2023, utilizando consultas avanzadas de SQL.

## Puntos Clave del Análisis

### 1. Métricas de Impacto Máximo
Se identifican los picos más altos de despidos registrados en un solo evento y se analizan las empresas que cesaron operaciones por completo (100% de su personal), evaluando también la relación entre los fondos recaudados y la supervivencia de la compañía.

### 2. Análisis por Empresa e Industria
Se agrupan y suman los despidos para determinar qué sectores sufrieron más:
* **Gigantes Tecnológicos:** Listado de las empresas con mayores volúmenes de despidos (Amazon, Google, Meta, etc.).
* **Sectores Vulnerables:** Identificación de las industrias más afectadas, destacando que los sectores de Consumo y Retail sufrieron impactos masivos durante el periodo analizado.

### 3. Distribución Geográfica y Temporal
* **Impacto por País:** Comparación del total de despidos por nación, donde Estados Unidos presenta las cifras más elevadas del dataset.
* **Evolución Anual:** Análisis del crecimiento de los despidos año tras año, identificando a 2022 como un año crítico y observando una tendencia acelerada en el primer trimestre de 2023.

### 4. Progresión Mensual (Rolling Totals)
Utilización de funciones de ventana para calcular totales acumulados mes a mes. Este análisis permite visualizar la curva de despidos a lo largo del tiempo, facilitando la comprensión de cómo se fue agravando la situación laboral global desde el inicio de la pandemia.

### 5. Rankings Avanzados con CTEs
Implementación de consultas complejas mediante el uso de múltiples Expresiones de Tabla Comunes (CTEs) y funciones de ranking como `DENSE_RANK()` para:
* Determinar el "Top 5" de empresas con más despidos por cada año de forma individual.
* Comparar el comportamiento de las empresas en diferentes etapas de su ciclo de vida.

### 6. Análisis por Etapa de Financiamiento
Evaluación de despidos según la etapa de la empresa (Series A, B, Post-IPO, etc.). Los resultados muestran que las empresas públicas (Post-IPO) son las que realizan los ajustes de personal más voluminosos.

---
**Conclusión:** Este análisis transforma datos brutos en información estratégica, revelando la magnitud de los cambios en el mercado laboral tecnológico y global en los últimos años.