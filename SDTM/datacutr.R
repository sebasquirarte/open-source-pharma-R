# Pharmaverse: datacutr
# Sebastian Quirarte-Justo
# Last Updated: December 2026

# https://pharmaverse.github.io/datacutr/

# The datacutr package provides an open-source tool that enables the
# pharmaceutical programming community to apply a data cut to SDTM data in R.

# A data cut is a subset of data selected according to predefined criteria.

# ---- Setup ----

install.packages(c("datacutr", "dplyr"))
library(datacutr) # Create clinical trial data cuts
library(dplyr) # Data manipulation

# ---- Create a Data Cut ----

# Load SDTM data stored as a list (based on sample data in package)
source_data <- list(
  ds = datacutr_ds, dm = datacutr_dm, ae = datacutr_ae, sc = datacutr_sc,
  lb = datacutr_lb, fa = datacutr_fa, ts = datacutr_ts
)

# View data
source_data$ds # Disposition
source_data$dm # Demographics
source_data$ae # Adverse Events
source_data$sc # Subject Characteristics
source_data$lb # Laboratory Test Results
source_data$fa # Findings About
source_data$ts # Trial Summary

# Create a DCUT dataset containing data cut date and description
dcut <- create_dcut(
  dataset_ds = source_data$ds,
  ds_date_var = DSSTDTC,
  filter = DSDECOD == "RANDOMIZATION",
  cut_date = "2022-06-04",
  cut_description = "Clinical Cutoff Date"
)

# View DCUT dataset
dcut

# Preprocess datasets
source_data$fa <- source_data$fa %>%
  mutate(DCUT_TEMP_FAXDTC = case_when(
    FASTDTC != "" ~ FASTDTC,
    FADTC != "" ~ FADTC,
    TRUE ~ as.character(NA)
  ))

# Data cut strategies:
# - Patient-level: Retain all records for eligible subjects (SC, DS).
# - Date-level: Retain eligible subjects' records dated on or before
#   the cutoff date (AE, LB, FA).
# - No cut: Preserve the original dataset without filtering (TS).
# - Special handling: Retain eligible subjects and remove death
#   information occurring after the cutoff date (DM).

# Process data cut
cut_data <- process_cut(
  source_sdtm_data = source_data,
  # Retain participants randomized on or before the cutoff date
  patient_cut_v = c("sc", "ds"),
  # Retain eligible participants' records dated on or before the cutoff
  date_cut_m = rbind(
    c("ae", "AESTDTC"),
    c("lb", "LBDTC"),
    c("fa", "DCUT_TEMP_FAXDTC")
  ),
  # Preserve the original dataset
  no_cut_v = c("ts"),
  dataset_cut = dcut,
  cut_var = DCUTDTM,
  # Clear death information occurring after the cutoff date
  special_dm = TRUE
)

# View data cut
cut_data

# Compare the number of records before and after the data cut
data.frame(
  Domain = names(source_data),
  Before = sapply(source_data, nrow),
  After = sapply(cut_data[names(source_data)], nrow)
)
