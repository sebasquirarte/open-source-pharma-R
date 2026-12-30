
# Pharmaverse: Overview and Practical Examples <a href="https://github.com/sebasquirarte/pharmaverse/"><img src="images/pharmaverse_logo.png" align="right" height="120" alt="biostats_logo" /></a>

<!-- badges: start -->

[![R](https://img.shields.io/badge/R-276DC3?logo=r&logoColor=white)](https://www.r-project.org/)
[![Pharmaverse](https://img.shields.io/badge/Pharmaverse-Ecosystem-00897B)](https://pharmaverse.org/)
[![CDISC](https://img.shields.io/badge/CDISC-Standards-0072B2)](https://www.cdisc.org/)
[![SDTM](https://img.shields.io/badge/SDTM-Clinical_Data-4472C4)](https://www.cdisc.org/standards/foundational/sdtm)
[![ADaM](https://img.shields.io/badge/ADaM-Analysis_Data-6A5ACD)](https://www.cdisc.org/standards/foundational/adam)

<!-- badges: end -->

### Objective

- Gain familiarity with the tools currently used in the pharmaceutical industry.
- Identify gaps that could be addressed through the development of new packages or tools.
- Develop expertise in R packages, professional coding practices, and end-to-end workflow examples.
  
### Background

[Pharmaverse](https://pharmaverse.org/) is an open-source ecosystem that brings together R packages designed for clinical trial workflows and regulatory submissions. It aims to eliminate duplication of solutions and tools by openly sharing code and implemented standards throughout the entire workflow, from raw data to regulatory submission.

This ecosystem follows the guidelines and implements the standards established by [Clinical Data Interchange Standards Consortium (CDISC)](https://www.cdisc.org/), a global nonprofit organization that develops and maintains standards for clinical and medical research. These standards aim to ensure that data are consistent, traceable, and easily exchanged across systems, teams, and regulatory authorities.

One of the most important CDISC standards is the [Study Data Tabulation Model (SDTM)](https://www.cdisc.org/standards/foundational/sdtm), which standardizes data organization and formatting to streamline data collection, management, analysis, and reporting processes.

Another important standard is the [Analysis Data Model (ADaM)](https://www.cdisc.org/standards/foundational/adam), which defines dataset and metadata standards that support the efficient generation, replication, and review of clinical trial statistical analyses. ADaM also ensures traceability between analysis results, analysis datasets, and the data represented in SDTM.

Both standards are required for regulatory submissions to the U.S. Food and Drug Administration (FDA) and Japan's Pharmaceuticals and Medical Devices Agency (PMDA).

### Pharmaverse Packages & Categories 

- [SDTM](https://github.com/sebasquirarte/pharmaverse/tree/main/SDTM)
  - [pharmaversesdtm](https://github.com/sebasquirarte/pharmaverse/blob/main/SDTM/pharmaversesdtm.R)
  - [sdtmchecks](https://github.com/sebasquirarte/pharmaverse/blob/main/SDTM/sdtmchecks.R)
- ADaM
- TLGs
- eSub
- Metadata
- Utility
- Python
- Developers

### Contents

This repository includes specific examples demonstrating the use of individual packages, as well as end-to-end workflows for clinical data analysis.
