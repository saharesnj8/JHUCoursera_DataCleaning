# Getting and Cleaning Data Course Project

## Overview

This repository contains the R script and documentation for the Getting and Cleaning Data course project.

The project uses the Human Activity Recognition Using Smartphones dataset and demonstrates the process of collecting, cleaning, merging, and summarizing data.

---

# Files

## run_analysis.R

The main R script that performs all data processing steps.

The script:

1. Downloads and unzips the dataset.
2. Reads training and testing data.
3. Assigns descriptive variable names.
4. Merges training and test datasets.
5. Extracts only mean and standard deviation measurements.
6. Replaces activity IDs with descriptive activity names.
7. Renames variables for better readability.
8. Creates a tidy dataset containing averages by subject and activity.
9. Saves the final output as `tidy_data.txt`.

---

## CodeBook.md

Describes:

- The dataset
- Variables in the final tidy dataset
- Data cleaning steps
- Transformations performed

---

## tidy_data.txt

The final tidy dataset created by `run_analysis.R`.

Each row represents one combination of:

- subject
- activity

Each measurement variable represents the average value for that subject and activity.

---

# How to Run the Analysis

1. Download or clone this repository.

2. Open R or RStudio.

3. Set the working directory to the repository folder.

4. Run:

```r
source("run_analysis.R")