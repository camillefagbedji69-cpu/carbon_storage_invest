library(raster)

##importation du raster

r <- raster("~/Mémoire Master 2025-2026/Data_folder/Workflow_test/c_storage_bas.tif")

# Enlever NoData
r[is.na(r[])] <- 0

# Statistiques
total_carbon <- cellStats(r, stat='sum')
mean_carbon  <- cellStats(r, stat='mean')
min_carbon   <- cellStats(r, stat='min')
max_carbon   <- cellStats(r, stat='max')
sd_carbon    <- cellStats(r, stat='sd')

print(total_carbon)
print(mean_carbon)
print(sd_carbon)
print(min_carbon)
print(max_carbon)

#library(raster)

library(dplyr)

zones  <- raster("C:/Users/ACER/Downloads/LULC_2020_clean.tif")

# S'assurer qu'ils ont la même projection et résolution
zones <- resample(zones, r, method="ngb")  # nearest neighbor pour zonage

# Extraire valeurs

vals <- data.frame(
  carbon = getValues(r),
  zone   = getValues(zones)
)

vals <- vals[!is.na(vals$carbon) & !is.na(vals$zone),]

# Statistiques par zone
stats <- vals %>%
  group_by(zone) %>%
  summarise(
    total = sum(carbon),
    mean  = mean(carbon),
    min   = min(carbon),
    max   = max(carbon),
    sd    = sd(carbon)
  )

print(stats)

