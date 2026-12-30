# Pharmaverse: pharmaversesdtm
# Sebastian Quirarte-Justo
# Last Updated: December 2026

# https://pharmaverse.github.io/pharmaversesdtm/index.html

# The pharmaversesdtm package provides example SDTM datasets for use in
# clinical data analysis, testing, and demonstration of pharmaverse packages.

# ---- Setup ----

install.packages(c("pharmaversesdtm"))
library(pharmaversesdtm) # Example SDTM datasets

# ---- Sample Datasets ----

#### ---- Generic ----

ae <- pharmaversesdtm::ae # Adverse Events
cm <- pharmaversesdtm::cm # Concomitant Medication
dm <- pharmaversesdtm::dm # Demography
ds <- pharmaversesdtm::ds # Disposition
eg <- pharmaversesdtm::eg # Electrocardiogram
ex <- pharmaversesdtm::ex # Exposure
is_ada <- pharmaversesdtm::is_ada # Immunogenicity Specimen Assessments for ADA
lb <- pharmaversesdtm::lb # Laboratory Measurements
mh <- pharmaversesdtm::mh # Medical History
pc <- pharmaversesdtm::pc # Pharmacokinetic Concentrations
pp <- pharmaversesdtm::pp # Pharmacokinetic Parameters
sdg_db <- pharmaversesdtm::sdg_db # SDG
smq_db <- pharmaversesdtm::smq_db # Standardized MedDRA Queries
suppae <- pharmaversesdtm::suppae # Supplemental Adverse Events
suppdm <- pharmaversesdtm::suppdm # Supplemental Demography
suppds <- pharmaversesdtm::suppds # Supplemental Disposition
sv <- pharmaversesdtm::sv # Subject Visits
ts <- pharmaversesdtm::ts # Trial Design
vs <- pharmaversesdtm::vs # Vital Signs

#### ---- Metabolic ----

dm_metabolic <- pharmaversesdtm::dm_metabolic # Demographic Dataset-metabolic
lb_metabolic <- pharmaversesdtm::lb_metabolic # Laboratory Measurements Dataset-metabolic
qs_metabolic <- pharmaversesdtm::qs_metabolic # Questionnaire Dataset-metabolic
vs_metabolic <- pharmaversesdtm::vs_metabolic # Vital Signs Dataset-metabolic

#### ---- Microbiology ----

be <- pharmaversesdtm::be # Biospecimen Events
mb <- pharmaversesdtm::mb # Microbiology Specimen
ms <- pharmaversesdtm::ms # Microbiology Susceptibility

#### ---- Neurology ----

ag_neuro <- pharmaversesdtm::ag_neuro # Procedure Agents Dataset-neuro
dm_neuro <- pharmaversesdtm::dm_neuro # Demographic Dataset-neuro
ft_neuro <- pharmaversesdtm::ft_neuro # Functional Tests Dataset-neuro
lb_neuro <- pharmaversesdtm::lb_neuro # Laboratory Test Dataset-neuro
nv_neuro <- pharmaversesdtm::nv_neuro # Neurological Assessment Dataset-neuro
rs_neuro <- pharmaversesdtm::rs_neuro # Disease Response and Clinical Classification Dataset-neuro
suppnv_neuro <- pharmaversesdtm::suppnv_neuro # Supplemental for Neurological Assessment Dataset-neuro

#### ---- Oncology ----

lb_onco_pcwg3 <- pharmaversesdtm::lb_onco_pcwg3 # Laboratory Measurements (PSA) for Oncology
rs_onco <- pharmaversesdtm::rs_onco # Disease Response for Oncology
rs_onco_ca125 <- pharmaversesdtm::rs_onco_ca125 # Disease Response (GCIG)
rs_onco_imwg <- pharmaversesdtm::rs_onco_imwg # Disease Response (IMWG)
rs_onco_irecist <- pharmaversesdtm::rs_onco_irecist # Disease Response (iRECIST) for Oncology
rs_onco_lymphoma <- pharmaversesdtm::rs_onco_lymphoma # Disease Response (Lymphoma Lugano 2014)
rs_onco_pcwg3 <- pharmaversesdtm::rs_onco_pcwg3 # Disease Response (PCWG3) for Oncology
rs_onco_pcwg4 <- pharmaversesdtm::rs_onco_pcwg4 # Disease Response (PCWG4) for Oncology
rs_onco_recist <- pharmaversesdtm::rs_onco_recist # Disease Response (RECIST 1.1) for Oncology
supprs_onco_ca125 <- pharmaversesdtm::supprs_onco_ca125 # Supplemental Qualifiers for RS_ONCO_CA125
supprs_onco_imwg <- pharmaversesdtm::supprs_onco_imwg # Supplemental Qualifiers for RS_ONCO_IMWG
supptr_onco <- pharmaversesdtm::supptr_onco # Supplemental Tumor Results for Oncology
tr_onco <- pharmaversesdtm::tr_onco # Tumor Results for Oncology
tr_onco_recist <- pharmaversesdtm::tr_onco_recist # Tumor Results (RECIST 1.1) for Oncology
tu_onco <- pharmaversesdtm::tu_onco # Tumor Identification for Oncology
tu_onco_recist <- pharmaversesdtm::tu_onco_recist # Tumor Identification (RECIST 1.1) for Oncology

#### ---- Ophthalmology ----

ae_ophtha <- pharmaversesdtm::ae_ophtha # Adverse Events for Ophthalmology
ex_ophtha <- pharmaversesdtm::ex_ophtha # Exposure for Ophthalmology
oe_ophtha <- pharmaversesdtm::oe_ophtha # Ophthalmic Examinations for Ophthalmology
qs_ophtha <- pharmaversesdtm::qs_ophtha # Questionnaire for Ophthalmology
sc_ophtha <- pharmaversesdtm::sc_ophtha # Subject Characteristic for Ophthalmology

#### ---- Pediatrics ----

dm_peds <- pharmaversesdtm::dm_peds # Demographic Dataset-pediatrics
vs_peds <- pharmaversesdtm::vs_peds # Vital Signs Dataset-pediatrics

#### ---- Vaccine ----

ce_vaccine <- pharmaversesdtm::ce_vaccine # Clinical Events for Vaccine
dm_vaccine <- pharmaversesdtm::dm_vaccine # Demographics for Vaccine
ex_vaccine <- pharmaversesdtm::ex_vaccine # Exposures for Vaccine
face_vaccine <- pharmaversesdtm::face_vaccine # Findings About Clinical Events for Vaccine
is_vaccine <- pharmaversesdtm::is_vaccine # Immunogenicity Specimen Assessments for Vaccine
suppce_vaccine <- pharmaversesdtm::suppce_vaccine # Supplemental Qualifiers for Clinical Events for Vaccine
suppdm_vaccine <- pharmaversesdtm::suppdm_vaccine # Supplemental Qualifiers for Demographics for Vaccine
suppex_vaccine <- pharmaversesdtm::suppex_vaccine # Supplemental Qualifiers for Exposures for Vaccine
suppface_vaccine <- pharmaversesdtm::suppface_vaccine # Supplemental Qualifiers for Findings About for Clinical Events for Vaccine
suppis_vaccine <- pharmaversesdtm::suppis_vaccine # Supplemental Qualifiers for Immunogenicity Specimen Assessments for Vaccine
vs_vaccine <- pharmaversesdtm::vs_vaccine # Vital Signs for Vaccine
