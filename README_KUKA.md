# KUKA Hand-Tracking Free-Form Drawing (ROS1 Noetic on Mac M1 via RoboStack)

## Overview

This project implements a **numerical inverse kinematics (IK) solver** for a 7-DOF KUKA manipulator and extends it into an **interactive human-in-the-loop system** using real-time hand tracking. This project enables **contactless teleoperation** of a KUKA manipulator using **MediaPipe hand tracking**. The right hand controls the end-effector position, while the left hand toggles drawing mode. The robot can draw **free-form trajectories in 3D space**, visualized in RViz.

## Demo

![kuka_demo](images/kuka_demo.gif "KUKA Hand Tracking Free-Form Drawing Demo")

---

## 🧠 Motivation

Analytical inverse kinematics becomes intractable for redundant manipulators like the **KUKA LWR (7-DOF)**.  
This project explores **iterative, Jacobian-based methods** to solve IK numerically while enabling intuitive human control through vision.

---

## Environment Setup (Mac M1)

### Install micromamba

```bash
curl -L micro.mamba.pm/install.sh | bash
source ~/.zshrc
```

### Create ROS1 Noetic environment

```bash
micromamba create -n ros_env -c conda-forge -c robostack-noetic ros-noetic-desktop
micromamba activate ros_env
```

### Fix CMake compatibility

```bash
micromamba install -n ros_env "cmake<4"
```

## Install ROS1 Noetic KUKA packages

```bash
micromamba activate ros_env
micromamba install -c conda-forge -c robostack-noetic \
  ros-noetic-joint-state-publisher \
  ros-noetic-robot-state-publisher
```

### Install dependencies

```bash
python -m pip install --upgrade pip
python -m pip install "mediapipe==0.10.21"
```

---

## Build & Run

```bash
cd ~/Downloads/ros1_kuka_ws
catkin_make
source devel/setup.bash
roslaunch kinematics_assignment kuka_launch.launch
```

---

## System Architecture

The implementation is split into two ROS nodes:

### 1. Hand Tracking Node (`mediapipe_hand_tracker.py`)

This node is responsible for webcam-based hand tracking and gesture interpretation.

Its role is to:

- open the Mac camera stream using OpenCV
- run **MediaPipe Hands** to detect and track up to two hands in real time
- use the **right hand** as the motion-control hand
- use the **left hand** as a drawing toggle gesture
- publish normalized hand-control signals to ROS topics

Published topics:

- `/hand/right_xy` — normalized 2D palm-center position of the right hand
- `/hand/right_z_delta` — a simple monocular depth proxy derived from right-hand fingertip positions relative to the wrist
- `/hand/draw_enable` — boolean draw state controlled by the left hand

Implementation details:

- The **right hand palm center** is estimated from wrist and MCP landmarks.
- A crude **depth proxy** is computed from fingertip vertical positions relative to the wrist, allowing approximate forward/backward control without a depth camera.
- The **left hand open score** is computed from fingertip-to-wrist distances.
- A small **hysteresis and frame counter** are used so draw activation is stable and does not flicker due to noisy detections.

This effectively turns the webcam into a lightweight gesture-based teleoperation interface.

### 2. KUKA Teleoperation Node (`kuka_node.py`)

This node consumes the tracked hand signals and converts them into KUKA arm motion.

Its role is to:

- subscribe to the hand-tracking topics
- smooth the incoming hand signals to reduce jitter
- map hand motion into a bounded robot workspace
- solve inverse kinematics for the KUKA end-effector target
- publish joint states to the manipulator
- visualize drawn strokes/trajectories in RViz

Implementation details:

- The node defines a safe Cartesian workspace using manually tuned bounds:
  - `x_min, x_max`
  - `y_min, y_max`
  - `z_min, z_max`
- The incoming right-hand signals are filtered with an exponential smoother:
  - `smooth_xy()`
  - `smooth_z()`
  - `map_hand_to_workspace()` converts hand observations into robot end-effector targets:
    - right-hand horizontal image motion controls robot lateral motion
    - right-hand vertical image motion controls robot vertical motion
    - the depth proxy controls forward/backward motion
    - The target point is then passed to `IK_functions.kuka_IK(...)` together with a fixed desired end-effector orientation.
    - The resulting joint configuration is published as a `JointState` message to the controller topic.

## Free-form drawing behavior

A drawing mode was added on top of teleoperation.

When drawing is enabled:

- the current end-effector target is appended to an RViz `LINE_STRIP` marker
- the robot motion leaves a continuous visual stroke in 3D space

When drawing is disabled:

- the robot can be repositioned without adding new points to the current stroke

To avoid unwanted connecting lines between separate drawing segments:

- a new marker is created each time drawing changes from `False` to `True`
- each stroke gets a new `stroke_id`
- this keeps individual drawing segments visually separate

A restart service is also provided:

- the KUKA joint configuration is reset to a known pose
- previous RViz strokes are deleted
- filters and stroke state are reinitialized

---

## Key Features

### Hand → Robot Mapping

- Image coordinates mapped to 3D workspace
- Includes smoothing and clamping
- Depth approximated without depth sensor

### Free-Form Drawing

- Drawing enabled via left-hand gesture
- Robot traces trajectory as `LINE_STRIP` markers
- Each stroke separated using unique IDs

### Stability Improvements

- Exponential smoothing (`alpha`)
- Gesture hysteresis to prevent flicker
- Workspace bounds for safety

---

## Workflow

```bash
micromamba activate ros_env
cd ~/Downloads/ros1_kuka_ws
source devel/setup.bash
roslaunch kinematics_assignment kuka_launch.launch
```

---

# Summary of the added functionality

## ⚙️ Key Features

### 🧮 Numerical Inverse Kinematics

- Implemented **Jacobian-based iterative IK**
- Uses **Damped Least Squares (Levenberg-Marquardt)** for stability
- Handles:
  - Redundancy (7 DOF)
  - Singularities
  - Orientation + position control

---

### 👁️ Vision-Based Teleoperation

- Real-time **hand tracking with MediaPipe**
- Extracts:
  - 2D palm position
  - Depth proxy (monocular)
  - Gesture-based drawing toggle
- Maps hand motion to **3D robot workspace**

---

### 🎨 Interactive Drawing in RViz

- End-effector traces paths in 3D space
- Visualized using **RViz Marker messages**
- Supports:
  - Continuous stroke drawing
  - Multiple drawing segments

---

### 🎮 Control & Mapping

- Smooth filtering of hand input (low-pass filtering)
- Workspace constraints for safe robot motion
- Intuitive mapping:
  - Hand position → Cartesian position
  - Gesture → draw/stop

---

## 🧠 Core Algorithm (IK)

The IK solver iteratively:

1. Computes forward kinematics
2. Calculates position & orientation error
3. Builds the **geometric Jacobian**
4. Applies **damped pseudo-inverse**
5. Updates joint angles

dq = J^T (J J^T + λ^2 I)^(-1) e

---

## 🛠️ Technologies Used

- ROS (rospy)
- Python
- NumPy
- MediaPipe (hand tracking)
- OpenCV
- RViz (visualization)

---

## Components

- **IK Solver (`IK_functions.py`)**
  - Iterative Jacobian-based IK (Damped Least Squares)
  - Computes joint updates to minimize pose error

- **Robot Control Node (`kuka_node.py`)**
  - Publishes joint states to control the manipulator
  - Maps hand motion → robot workspace
  - Handles drawing visualization via RViz markers

- **Hand Tracking Node (`mediapipe_hand_tracker.py`)**
  - Uses MediaPipe for real-time hand tracking
  - Publishes hand position and gesture states

---

This extension turns the original KUKA IK assignment into an interactive vision-based teleoperation demo with:

- **real-time hand tracking**
- **gesture-controlled drawing mode**
- **workspace-mapped end-effector control**
- **smoothed motion for more stable teleoperation**
- **RViz-based free-form drawing visualization**

In practice, this allows the user to move the KUKA manipulator with the right hand and use the left hand to start or stop drawing, creating a simple but effective **contactless free-form robot drawing interface** on macOS with ROS1 Noetic.

This project extends a standard KUKA IK setup into a **vision-based
teleoperation system** with: - real-time hand tracking - gesture-based
control - smooth IK-driven motion - interactive 3D drawing

It demonstrates how **computer vision and graphics + robotics** can be combined to
create intuitive human-robot interaction without physical controllers.

## Important notes

- This setup uses **RoboStack ROS inside micromamba**, so a separate system ROS installation such as `/opt/ros/noetic` should **not** be sourced.
- After building the workspace, `source devel/setup.bash` is required so ROS can discover the package and launch files.
- MediaPipe may print a macOS camera warning related to Continuity Camera, but in this setup it did not prevent the node from running.
