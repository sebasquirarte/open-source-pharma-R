# Pharmaverse: datacutr
# Sebastian Quirarte-Justo
# Last Updated: December 2026

# https://pharmaverse.github.io/datacutr/

# The sdtmchecks package provides an open source tool that enables the 
# pharmaceutical programming community to apply a data cut to SDTM data in R.

# A data cut is a subset of data selected according to predefined criteria.

# ---- Setup ----

install.packages(c("datacutr"))
library(datacutr) # Create clinical trial data cuts

# ---- Create a Data Cut ----

# Load SDTM data stored as a list (based on sample data in package)
source_data <- list(
  ds = datacutr_ds, dm = datacutr_dm, ae = datacutr_ae, sc = datacutr_sc,
  lb = datacutr_lb, fa = datacutr_fa, ts = datacutr_ts
)

