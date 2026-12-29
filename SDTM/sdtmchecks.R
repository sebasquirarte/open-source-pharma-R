# Pharmaverse: sdtmchecks 
# Sebastian Quirarte-Justo | Laboratorios Sophia S.A. de C.V.
# Last Updated: December 2026

# https://pharmaverse.github.io/sdtmchecks/index.html

# The purpose of the sdtmchecks package is to help detect and investigate 
# potential analysis relevant issues in SDTM data. This is done using a set of 
# data check functions. These check functions are intended to be generalizable, 
# actionable, and meaningful for analysis.

# ---- Setup ----

install.packages("sdtmchecks")
library(sdtmchecks)

# ---- Sample Datasets ----

# Create sample data frames
AE <- data.frame(
  USUBJID = 1:3,
  AEDECOD = c("AE1","AE2","AE3"),
  AEDTHDTC = c("2017-01-01","2017",NA),
  stringsAsFactors=FALSE
)

DS <- data.frame(
  USUBJID = 4:7,
  DSSCAT = "STUDY DISCON", 
  DSDECOD = "DEATH",
  DSSTDTC = c("2018-01-01","2017-03-03","2018-01-02","2016-10"),
  stringsAsFactors=FALSE
)
