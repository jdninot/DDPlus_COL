# DD+

## HIV–HPV in Colombia Project

This repository contains the code and resources used for data management, data cleaning, statistical analysis, and results generation for the **HIV–HPV in Colombia project**.

## Repository Structure

The repository is organized into three main directories:

- **`CODE/`**: Contains scripts for data cleaning, validation, sample size calculations, and statistical analysis.
- **`DATA/`**: Contains the datasets and associated data files used in the project.
- **`ENV/`**: Contains environment-related files and resources required for project reproducibility.

### Directory Overview

```text
DD+/
│
└── BL-6FUP/
    │
    ├── CODE/
    │   │
    │   ├── Analysis/
    │   │   ├── Leaders_Providers/
    │   │   │   ├── 2_1_P_Descriptive_analysis.R
    │   │   │   └── 2_2_P_Statistical_modeling.R
    │   │   │
    │   │   └── Patients/
    │   │       ├── 2_1_P_Descriptive_analysis.R
    │   │       └── 2_2_P_Statistical_modeling.R
    │   │
    │   ├── Data cleansing/
    │   │   ├── Leaders_Providers/
    │   │   │   ├── 1_1_Data_cleansing.R
    │   │   │   ├── 1_2_Validation_others.R
    │   │   │   └── 1_3_Data_cleansing_CSRI.R
    │   │   │
    │   │   └── Patients/
    │   │       ├── 1_1_Data_cleansing.R
    │   │       ├── 1_2_Validation_others.R
    │   │       └── 1_3_Data_cleansing_CSRI.R
    │   │
    │   └── Sample Size/
    │       ├── 0_Sample_Size.html
    │       └── 0_Sample_Size.qmd
    │
    ├── DATA/
    │   ├── CentroNIHREnSaludGlo_DATA_2026-07-04_0002.csv
    │   └── CentroNIHREnSaludGlo_R_2026-07-04_0002.r
    │
    └── ENV/
```

## Code Organization

The scripts are organized according to the main stages of the data processing and analysis workflow:

| Directory | Description |
|---|---|
| `Data cleansing/` | Data cleaning, preparation, and validation scripts. |
| `Analysis/` | Descriptive analyses and statistical modeling. |
| `Sample Size/` | Sample size calculations and related reports. |

The scripts are further divided into two study populations:

- **Leaders and Providers**
- **Patients**

## Data

The `DATA/` directory contains the datasets and associated files required to run the analysis scripts.

**Note:** Access to the original project data may be restricted. Do not upload identifiable, confidential, or sensitive participant information to this repository.

## Reproducibility

The `ENV/` directory is intended to store files and resources related to the computational environment, including package dependencies and configuration files.


