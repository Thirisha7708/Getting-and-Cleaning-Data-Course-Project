CodeBook

Dataset: Human Activity Recognition Using Smartphones

Variables:
subject - ID of the participant
activity - Activity performed

Activities:
WALKING
WALKING_UPSTAIRS
WALKING_DOWNSTAIRS
SITTING
STANDING
LAYING

Measurements:
Mean and standard deviation of accelerometer and gyroscope signals.

Transformations:
1. Combined training and test datasets
2. Extracted mean and standard deviation variables
3. Replaced activity IDs with descriptive names
4. Created tidy dataset with average values for each subject and activity