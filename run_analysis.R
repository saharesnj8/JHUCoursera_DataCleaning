library(dplyr)

# Download and unzip dataset

fileUrl <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
download.file(fileUrl, destfile = "dataset.zip", method = "curl")
unzip("dataset.zip")
list.files("UCI HAR Dataset")

# Read data

activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt",
                              col.names = c("activity_id", "activity"))
activity_labels


features <- read.table("UCI HAR Dataset/features.txt",
                       col.names = c("feature_id", "feature"))
head(features, n = 20)

## Train data

x_train <- read.table(
  "UCI HAR Dataset/train/X_train.txt")
x_train

names(x_train) <- features$feature


y_train <- read.table(
  "UCI HAR Dataset/train/y_train.txt",
  col.names = "activity_id")
head(y_train, n = 3)


subject_train <- read.table(
  "UCI HAR Dataset/train/subject_train.txt",
  col.names = "subject")
head(subject_train, n = 3)

## Test data

x_test <- read.table(
  "UCI HAR Dataset/test/X_test.txt"
)

names(x_test) <- features$feature


y_test <- read.table(
  "UCI HAR Dataset/test/y_test.txt",
  col.names = "activity_id"
)

subject_test <- read.table(
  "UCI HAR Dataset/test/subject_test.txt",
  col.names = "subject"
)

# Merge test and train data

train_data <- cbind(subject_train, y_train, x_train)
test_data  <- cbind(subject_test, y_test, x_test)

merged_data <- rbind(train_data, test_data)
View(merged_data)


# Extract only the mean() and std() measurements

selected_features <- grep(
  "mean\\(\\)|std\\(\\)",
  names(merged_data),
  value = TRUE
)

merged_data <- merged_data %>%
  select(subject, activity_id, all_of(selected_features))

View(merged_data)


# Use descriptive activity names

merged_data <- merge(
  merged_data,
  activity_labels,
  by = "activity_id"
)


# Remove activity_id because activity name is now available
merged_data <- merged_data %>%
  select(subject, activity, everything(), -activity_id)

View(merged_data)


# Make variable names more descriptive

names(merged_data) <- gsub("^t", "Time", names(merged_data))
names(merged_data) <- gsub("^f", "Frequency", names(merged_data))
names(merged_data) <- gsub("Acc", "Accelerometer", names(merged_data))
names(merged_data) <- gsub("Gyro", "Gyroscope", names(merged_data))
names(merged_data) <- gsub("Mag", "Magnitude", names(merged_data))
names(merged_data) <- gsub("\\.", "", names(merged_data))
names(merged_data) <- gsub("-", "_", names(merged_data))



# Create independent tidy dataset

tidy_data <- merged_data %>%
  group_by(subject, activity) %>%
  summarise(
    across(
      everything(),
      mean
    ),
    .groups = "drop"
  )

View(tidy_data)

# Save tidy dataset
write.table(
  tidy_data,
  "tidy_data.txt",
  row.names = FALSE
)

