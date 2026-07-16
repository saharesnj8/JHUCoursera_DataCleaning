# CodeBook

## Project Description

This project uses the Human Activity Recognition Using Smartphones (HAR) dataset collected from Samsung Galaxy S smartphones.

The original dataset contains measurements collected from the accelerometer and gyroscope sensors of 30 subjects performing six different activities.

The purpose of this project is to demonstrate data collection, cleaning, merging, and creation of a tidy dataset.

---

# Original Dataset

The dataset includes:

- Training data
- Test data
- Activity labels
- Feature names

The training and test datasets contain measurements from smartphone sensors.

Each observation represents measurements recorded while a subject performed an activity.

---

# Variables in the Final Tidy Dataset

The final dataset (`tidy_data.txt`) contains:

## subject

Identifier for the participant who performed the activity.

- Range: 1–30

## activity

The activity performed by the subject.

Possible values:

- WALKING
- WALKING_UPSTAIRS
- WALKING_DOWNSTAIRS
- SITTING
- STANDING
- LAYING

---

## Measurement Variables

The remaining variables represent the average of selected sensor measurements.

Only measurements containing:

- mean()
- std()

from the original dataset were retained.

These variables include measurements from:

- Accelerometer
- Gyroscope
- Magnitude measurements
- Time-domain measurements
- Frequency-domain measurements

Examples:

- TimeBodyAccelerometer_mean_X
- TimeBodyAccelerometer_std_X
- FrequencyBodyGyroscope_mean_Z

---

# Data Cleaning and Transformation Steps

The following steps were performed in `run_analysis.R`:

## 1. Downloading the dataset

The UCI Human Activity Recognition dataset was downloaded from the provided course URL and unzipped.

---

## 2. Reading the data

The following files were imported:

- activity_labels.txt
- features.txt
- train/X_train.txt
- train/y_train.txt
- train/subject_train.txt
- test/X_test.txt
- test/y_test.txt
- test/subject_test.txt

---

## 3. Assigning descriptive variable names

The feature names from `features.txt` were assigned to the measurement datasets:

- X_train
- X_test

This replaced generic column names with meaningful measurement names.

---

## 4. Merging training and test datasets

The training and test observations were combined using:

- `rbind()`

The subject IDs, activity IDs, and measurements were combined using:

- `cbind()`

---

## 5. Extracting mean and standard deviation measurements

Only variables containing:

- `mean()`
- `std()`

were retained.

The following variables were removed because they were not required for the analysis.

---

## 6. Adding descriptive activity names

The numeric activity IDs were replaced with descriptive activity names using:

`activity_labels.txt`

For example:

- 1 → WALKING
- 2 → WALKING_UPSTAIRS
- 4 → SITTING

---

## 7. Renaming variables

Variable names were improved by replacing abbreviations:

- t → Time
- f → Frequency
- Acc → Accelerometer
- Gyro → Gyroscope
- Mag → Magnitude

Additional formatting changes:

- Removed periods
- Replaced hyphens with underscores

---

## 8. Creating the final tidy dataset

A second independent tidy dataset was created.

The mean of each measurement variable was calculated for each:

- subject
- activity

The final dataset was saved as:

`tidy_data.txt`