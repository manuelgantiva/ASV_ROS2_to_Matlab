
### Description

- This code is developed using ROS2 Humble.
- It is part of the projects carried out by the research group **Optimization and Control of Distributed Systems**.
- This repository contains the MATLAB scripts required to extract information from various ROS2 bag files, produced by the `ASV_Loyola_low_level` project.
- The code **depends on the MATLAB ROS Toolbox**.
- It is **recommended to use MATLAB version 2024 or later** for best compatibility.

![](https://www.uloyola.es/templates/v6/images/isologo_loyola_principal.svg)

# ASV ROS to MATLAB - Installation and Usage Guide

## Table of Contents

1. [Requirements](#requirements)  
2. [Custom Message Configuration](#custom-message-configuration)  
3. [Folder Structure](#folder-structure)  
4. [Usage](#usage)  

---

## Requirements

To run this project, you must have the following:

- MATLAB **2024a or later**  
- **ROS Toolbox** (from MATLAB Add-Ons)  
- Python **3.9.13**  
- Visual Studio **Community 2019**  

---

## Custom Message Configuration

- Install Python 3.9.13 as administrator.  
- To generate custom ROS2 message interfaces, run the following commands in MATLAB:

```matlab
folderPath = fullfile(pwd, "custom");
ros2genmsg(folderPath);
```
 
 **Note**: If a Python executable error appears, click the link shown in the ROS Toolbox error message in the Command Window and follow the instructions.

- In MATLAB, click `Browse` and select the location where Python was installed.
- Download **Visual Studio Community 2019** and open the installer. In the **Workloads** section (under **Desktop & Mobile**), select **"Desktop development with C++"** and install it. This will install the **C++ compiler** required for building custom ROS2 messages in MATLAB.

- Run the custom message generation commands again:

  ```matlab
  folderPath = fullfile(pwd, "custom");
  ros2genmsg(folderPath);
  ```
  
**Note**: If an error related to the C++ compiler appears, run and select the Visual Studio option when prompted.

```matlab
  mex -setup cpp
  ```


## Folder Structure

### /Data
This folder stores all the automatically generated data and plots. It is included in `.gitignore` and must remain empty in the repository.

### /Extraer
Contains all scripts used to extract data from specific ROS2 topics. Each function requires the ROS2 bag directory and topic name as input parameters.

### /Figuras
Contains scripts to plot data from extracted topics. Function parameters vary depending on the type of plot, but the last argument should always be the output directory for the saved figures.

### /Custom
Stores the folders defining the custom message types used in this project:
- `asv_interfaces`
- `mavros_msgs`

When running `first_time.m`, MATLAB will generate a `matlab_msg_gen` folder inside `/custom`. This folder is team-specific and is excluded from version control via `.gitignore`.

---

## Usage

### first_time.m
Run this script only once when setting up the repository, or whenever new custom message types are added.

### main.m
The main script. It:
1. Extracts data from specified ROS2 topics  
2. Aligns timestamps  
3. Converts the data into tables  
4. Optionally saves it for later use  
5. Plots selected variables using predefined scripts