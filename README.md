# Análisis de viajes en taxi en Chicago

Proyecto de análisis de datos sobre viajes en taxi en Chicago (noviembre de 2017). Analiza las compañías y los barrios con más viajes, y prueba una hipótesis sobre el efecto del clima en la duración de los viajes al aeropuerto.

## Objetivos

- Identificar las compañías de taxi con mayor número de viajes.
- Identificar los 10 barrios con más viajes en promedio como destino.
- Probar la hipótesis: *"La duración promedio de los viajes desde el Loop hasta el Aeropuerto Internacional O'Hare cambia los sábados lluviosos"*.

## Datos

| Archivo | Contenido |
|---|---|
| `moved_project_sql_result_01.csv` | Compañías de taxi y número de viajes (`company_name`, `trips_amount`) |
| `moved_project_sql_result_04.csv` | Barrios de destino y promedio de viajes (`dropoff_location_name`, `average_trips`) |
| `moved_project_sql_result_07.csv` | Viajes del Loop a O'Hare en sábado, con fecha, clima y duración (`start_ts`, `weather_conditions`, `duration_seconds`) |

Los archivos provienen de consultas SQL sobre la base de datos de viajes. El repositorio incluye además:

- `viajes_loop_ohare_sabados.sql`: consulta que genera `moved_project_sql_result_07.csv`. Une los viajes con el clima de cada hora y lo clasifica como `Good` o `Bad`.
- `descarga_clima.py`: descarga la tabla de clima de Chicago de 2017 y la convierte en un DataFrame.

## Herramientas

- SQL (PostgreSQL)
- Python 3
- pandas, NumPy
- Matplotlib
- SciPy (`stats.ttest_ind`)
- requests, BeautifulSoup
- Jupyter Notebook

## Proceso

1. **Carga y revisión de datos:** tipos de datos, valores y estadísticas descriptivas.
2. **Análisis exploratorio:** gráficas de barras de viajes por compañía y del top 10 de barrios de destino.
3. **Prueba de hipótesis:**
   - Todos los registros del tercer archivo son sábados, así que se compararon los sábados con lluvia (`Bad`, 180 viajes) contra los sábados sin lluvia (`Good`, 888 viajes).
   - **H₀:** la duración promedio de los viajes es igual los sábados lluviosos y los sábados sin lluvia.
   - **H₁:** la duración promedio de los viajes es diferente los sábados lluviosos.
   - Nivel de significancia: **α = 0.05**.
   - Prueba t de Welch para dos muestras independientes (`equal_var=False`).

## Resultados

- **Flash Cab** es la compañía con más viajes, con una ventaja considerable sobre las demás.
- **Loop, River North, Streeterville y West Loop** concentran la mayor demanda como destino.
- **Prueba de hipótesis:** p-value ≈ 6.7 × 10⁻¹² < 0.05, por lo que se rechaza H₀. Los sábados lluviosos los viajes del Loop a O'Hare duran en promedio unos **7 minutos más** (≈ 2,427 s contra ≈ 2,000 s).

## Cómo ejecutarlo

```bash
git clone <url-del-repositorio>
cd <carpeta-del-repositorio>
pip install pandas numpy matplotlib scipy jupyter requests beautifulsoup4 lxml
jupyter notebook Proyecto8.ipynb
```

Los archivos CSV deben estar en la misma carpeta que el notebook.

## Estructura

```
├── Proyecto8.ipynb
├── descarga_clima.py
├── viajes_loop_ohare_sabados.sql
├── moved_project_sql_result_01.csv
├── moved_project_sql_result_04.csv
├── moved_project_sql_result_07.csv
└── README.md
```

## Autor

Santiago Diaz
