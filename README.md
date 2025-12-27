# Carbon-InVEST: Spatial Modeling of Ecosystem Carbon Storage

## 📌 Context & Overview
Quantifying carbon sequestration is a cornerstone of climate regulation and conservation planning. This project estimates the spatial distribution of carbon stocks (Aboveground, Belowground, Soil, and Dead Matter) using the **InVEST Carbon Storage and Sequestration model**. By integrating high-resolution ESA WorldCover data, it identifies high-value ecological zones and assesses the impact of land use on regional carbon sinks.

## 🎯 Objectives
* **Carbon Quantification:** Estimating total metric tons of carbon across diverse carbon pools.
* **Spatial Mapping:** Visualizing carbon density based on Land Use/Land Cover (LULC) types.
* **Zonal Statistics:** Generating detailed ecological reports to support sustainable landscape management.

## 🛠️ Tech Stack & Methodology
* **Modeling:** InVEST 3.16.2 (Natural Capital Project).
* **Data Sources:** ESA WorldCover 10m (Sentinel-1 & Sentinel-2) via Google Earth Engine.
* **Analysis:** R (Raster processing and statistical summaries).
* **GIS:** QGIS for spatial validation and cartographic rendering.



### Workflow:
1. **LULC Preprocessing:** Reprojecting and aligning ESA WorldCover rasters to 30m resolution.
2. **Biophysical Parameterization:** Configuring carbon density tables for specific land cover classes.
3. **Model Execution:** Running the InVEST engine to generate carbon storage rasters.
4. **Statistical Extraction:** Using R to compute mean, standard deviation, and totals per land-cover zone.

## 🚀 Key Results
* **Baseline Scenario Total:** **602,102,204 metric tons** of carbon stored.
* **Mean Density:** **206.88 t/ha** across the study area.
* **Spatial Patterns:** High biomass zones (Forests/Woodlands) reached maximum densities of **270 t/ha**, while agricultural and urban areas showed significantly lower sequestration capacity.
* **Conservation Value:** Detailed identifying of critical areas where land-use change would result in the highest carbon emissions.



## 🔮 Perspectives for Improvement
* **Scenario Modeling:** Projecting future LULC changes to simulate potential carbon sequestration or emission trends.
* **Local Calibration:** Refining biophysical tables with field-measured carbon data for higher local precision.
* **Pool Partitioning:** Independent analysis of soil organic carbon vs. biomass for targeted climate policies.
* **Multi-Criteria GIS:** Overlaying protected area boundaries and topography to optimize reforestation strategies.
