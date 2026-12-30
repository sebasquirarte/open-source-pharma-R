# Pharmaverse: sdtmchecks
# Sebastian Quirarte-Justo
# Last Updated: December 2026

# https://pharmaverse.github.io/sdtmchecks/index.html

# The sdtmchecks package helps detect and investigate potential analysis
# relevant issues in SDTM data. This is done using a set of data check
# functions intended to be generalizable, actionable, and meaningful.

# ---- Setup ----

install.packages(c("pharmaversesdtm", "sdtmchecks"))
library(pharmaversesdtm) # Example SDTM datasets
library(sdtmchecks) # SDTM data validation

# ---- Sample Datasets ----

# Load SDTM datasets into the global environment
data("ae", package = "pharmaversesdtm")
data("dm", package = "pharmaversesdtm")
data("ds", package = "pharmaversesdtm")
data("ex", package = "pharmaversesdtm")
data("lb", package = "pharmaversesdtm")
data("vs", package = "pharmaversesdtm")
data("cm", package = "pharmaversesdtm")
data("mh", package = "pharmaversesdtm")

# Create sample dataframes from package documentation
AE <- data.frame(
  USUBJID = 1:3,
  AEDECOD = c("AE1", "AE2", "AE3"),
  AEDTHDTC = c("2017-01-01", "2017", NA),
  stringsAsFactors = FALSE
)

DS <- data.frame(
  USUBJID = 4:7,
  DSSCAT = "STUDY DISCON",
  DSDECOD = "DEATH",
  DSSTDTC = c("2018-01-01", "2017-03-03", "2018-01-02", "2016-10"),
  stringsAsFactors = FALSE
)

# ---- Running a Check ----

# check_ae_ds_partial_death_dates(AE,DS)

# This check flags records with partial death dates (i.e. length <10) in AE and
# DS. If any are found, then data check returns FALSE with attributes containing
# a list of flagged records as well as a brief message explaining the result.
# If no issues are detected the check returns TRUE.

check_ae_ds_partial_death_dates(AE, DS)

# ---- Running multiple checks ----

# Run the checks and save as an object called "myreport"
myreport <- run_all_checks(
  metads = sdtmchecksmeta,
  priority = c("High", "Medium", "Low"), # subset checks based on priority
  type = c("ALL", "ONC", "COVID", "PRO", "OPHTH"), # subset checks based category
  verbose = TRUE
)

class(myreport) # results in a list object
names(myreport) # each check result is saved in a slot of the list
myreport[["check_ae_aedecod"]] # investigate the results of a check

# Explore results
names(myreport)

# Examine a specific check
myreport[["check_ae_aedecod"]]
