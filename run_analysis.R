# Step 1: Read feature names and activity labels
features <- read.table("UCI HAR Dataset/features.txt")
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")

# Step 2: Read training data
x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

# Step 3: Read test data
x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")

# Step 4: Merge training and test datasets
x_data <- rbind(x_train, x_test)
y_data <- rbind(y_train, y_test)
subject_data <- rbind(subject_train, subject_test)

# Step 5: Label the dataset with descriptive variable names
colnames(x_data) <- features[,2]
colnames(y_data) <- "activity"
colnames(subject_data) <- "subject"

# Step 6: Combine all data into one dataset
merged_data <- cbind(subject_data, y_data, x_data)

# Step 7: Extract only mean and standard deviation measurements
mean_std <- merged_data[, grepl("mean|std", names(merged_data))]
mean_std <- cbind(subject_data, y_data, mean_std)

# Step 8: Use descriptive activity names
mean_std$activity <- activity_labels[mean_std$activity, 2]

# Step 9: Create a tidy dataset with average of each variable
tidy_data <- aggregate(. ~ subject + activity, mean_std, mean)

# Step 10: Write the tidy dataset to a file
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)