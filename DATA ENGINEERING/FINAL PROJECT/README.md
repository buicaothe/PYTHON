# Introduction to Data Engineering — Final Project
**Weather Forecast Comparison at Turku Airport (FMI Station 101065)**

- **Author:** BUI CAO THE (DEAI25B)
- **Location:** Turku Airport (`60.5141° N, 22.2628° E`, FMI Station ID: `101065`)
- **Forecast Services:** FMI (HARMONIE) & Open-Meteo
- **Observation Source:** FMI Weather Observations (`t2m`)

---

## 1. Project Overview
This project implements a complete ETL (Extract, Transform, Show) pipeline to compare hourly temperature forecasts from **FMI** and **Open-Meteo** against actual hourly observations recorded at **Turku Airport (station 101065)**.

- Forecasts were fetched twice at noon Finnish time (**12:00 EET / 10:00 UTC**) on **December 5, 2026** and **December 6, 2026**, preserving all raw files without overwriting previous fetches.
- All timestamps are normalized and scored in **UTC** at `10:00Z` (12:00 `Europe/Helsinki` winter time).
- **Further Work Included:** After computing daily winners in UTC, timestamps are converted to `Europe/Helsinki` for the final visualization.

---

## 2. Directory Structure & File Locations

```text
FINAL PROJECT/
├── data/
│   ├── raw/
│   │   ├── fmi_forecast_20261205_1000Z.xml     # FMI forecast fetched on Dec 5 at 10:00Z
│   │   ├── fmi_forecast_20261206_1001Z.xml     # FMI forecast fetched on Dec 6 at 10:01Z
│   │   ├── open_meteo_20261205_1000Z.json      # Open-Meteo forecast fetched on Dec 5 at 10:00Z
│   │   ├── open_meteo_20261206_1001Z.json      # Open-Meteo forecast fetched on Dec 6 at 10:01Z
│   │   └── fmi_observation_101065.xml          # Actual FMI observations (Dec 5–8, 2026)
│   └── processed/
│       └── temperatures.csv                    # Combined & cleaned UTC temperature table (388 rows)
├── fetch_forecasts.py                          # Step 1A: Extract raw forecasts (FMI XML & Open-Meteo JSON)
├── fetch_observations.py                       # Step 1B: Extract actual FMI airport observations (XML)
├── main_fetch_transform_plot.ipynb             # Main Jupyter Notebook: Transform, Score, and Plot
├── temperature_comparison.png                  # Final comparison chart with daily winners
└── README.md                                   # Project documentation
```
---

## 3. Prerequisites
Make sure Python 3 is installed along with the required libraries:

```bash
pip install pandas matplotlib lxml jupyter
```

---

## 4. Commands to Run

### Option A: Run via Terminal
1. **Fetch hourly temperature forecasts** (executed at 12:00 EET / 10:00 UTC on two different days):
   ```bash
   python fetch_forecasts.py
   ```
2. **Fetch actual Turku Airport observations** (executed after the forecast dates have passed):
   ```bash
   python fetch_observations.py
   ```
3. **Open and run the Jupyter Notebook** to transform data, calculate winners, and generate the plot:
   ```bash
   jupyter notebook main_fetch_transform_plot.ipynb
   ```

### Option B: Run Everything Inside Jupyter Notebook
Open `main_fetch_transform_plot.ipynb` and select **Restart & Run All**.
- By default, `RUN_EXTRACT1 = False` and `RUN_EXTRACT2 = False` so the saved noon datasets in `data/raw/` are preserved when re-running the notebook.
- Set either flag to `True` only if you want to trigger `fetch_forecasts.py` or `fetch_observations.py` directly from the notebook.

---

## 5. What Each Step Does

1. **Extract (`fetch_forecasts.py` & `fetch_observations.py`):**
   - Requests hourly temperature forecasts from **Open-Meteo** (JSON, UTC default) and **FMI HARMONIE WFS** (XML, UTC) in the same run.
   - Saves responses into `data/raw/` using UTC timestamps (`YYYYMMDD_HHMMZ`) in filenames so earlier fetches are never overwritten.
   - Fetches actual hourly `t2m` observations for station `101065` from `2026-12-05T00:00:00Z` to `2026-12-08T23:00:00Z` into `data/raw/fmi_observation_101065.xml`.

2. **Transform (`main_fetch_transform_plot.ipynb`, Sections 3.1–3.5):**
   - Parses all Open-Meteo JSON files and FMI XML files (using `BsWfs` namespace).
   - Standardizes all timestamps to **UTC** (`pd.to_datetime(..., utc=True)`).
   - Combines all sources into a single `pandas.DataFrame` with three columns: `time`, `temperature` (°C), and `service`.
   - Removes missing values, sorts chronologically, and exports the final table to `data/processed/temperatures.csv`.

3. **Evaluate & Show (`main_fetch_transform_plot.ipynb`, Sections 3.6–3.7):**
   - Filters rows at **10:00 UTC** (`12:00 Europe/Helsinki`) and computes absolute error (`|Forecast - Actual|`) against `Turku Airport (Obs)` to identify the daily winner.
   - Converts timestamps to `Europe/Helsinki` timezone (**Further work**) after scoring.
   - Plots a multi-line time-series chart (`temperature_comparison.png`) with a solid black line for actual observations, dashed lines for each forecast run, and the daily winners displayed underneath.

---

## 6. Results Summary (at 10:00 UTC / 12:00 EET)

| Date | Winner | Forecast (°C) | Actual (°C) | Absolute Error (°C) |
| --- | --- | :---: | :---: | :---: |
| 2026-12-05 | Open-Meteo (20261205) | 0.7 | 3.1 | 2.40 |
| 2026-12-06 | Open-Meteo (20261206) | 3.4 | 4.4 | 1.00 |
| 2026-12-07 | Open-Meteo (20261205) | 2.9 | 2.7 | 0.20 |
| 2026-12-08 | Open-Meteo (20261206) | 2.1 | 2.0 | 0.10 |

![Turku Airport Temperature Comparison](temperature_comparison.png)

