#Creating timelapse videos in R using sequential photo series from Game Camera or other sources

### Author- Ryan Mckenzie
### Contact- ryan.mckenzie@water.ca.gov
### Date- 1/6/26
### R version- 4.5.1


# Useful Tip 2 : I used the  "Power Rename" tool in the Power Tools Microsoft add-on in the Microsoft store to batch rename files with correct numbering scheme (i.e. convert DSCF001 to DSCF1001).
# https://learn.microsoft.com/en-us/windows/powertoys/powerrename

#Libraries and Settings-------------------------------------------------------------
library(av)

#Step 1: Set-up---------------------------------------------------------------------
#Date of interest, format needs to be YYYY_MM_DD.

Date<-"2025_12_29"  #Used to find correct image folder and output file name
Location<-"Upstream" #Used for output file name

# Define the path to the folder containing your images
# Images need to be in all the same folder and need to be in correct order. 
image_dir <- paste("Enter pathway here",Date,sep = "") 


# Define the output video file name and location
output_video <- paste("Enter pathway here",Date,Location,".mp4",sep = "")


# Define the desired frame rate (frames per second)
# 24-30 fps is standard for smooth video
frame_rate <- 30

#Step 2: Read in Image Files---------------------------------------------------------
#Get all image files (assuming jpg format, change if needed)
image_files <- list.files(image_dir, pattern = "\\.JPG$", full.names = TRUE)


# Ensure files are in correct sequential order
# (The default sort should work if files are named with leading zeros)
image_files <- sort(image_files) 
 

# Optional: Display the first few files to verify order
head(image_files)


# Step 3. Encode the video------------------------------------------------------------
av_encode_video(
  input = image_files, 
  output = output_video, 
  framerate = frame_rate,
  vfilter = "scale=-2:720,format=yuv420p")  #scale=-2:720: This filter resizes the images to a height of 720 pixels while automatically calculating the width to preserve the aspect ratio and ensuring the dimensions are divisible by 2 (which is required by many video codecs).
                                            #format=yuv420p: This sets the pixel format to yuv420p, which is necessary for broad compatibility with most video players (especially for MP4 files).

# Encode the video and rotate portrait style if camera is in different orientation
#av_encode_video(
 # input = image_files, 
  #output = output_video, 
  #framerate = frame_rate,
  #vfilter = "scale=-2:720,transpose=1") # Added transpose filter


