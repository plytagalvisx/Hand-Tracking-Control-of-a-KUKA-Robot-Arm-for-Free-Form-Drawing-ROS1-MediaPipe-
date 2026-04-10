# Install script for directory: /Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/tiago_tutorials/play_with_sensors

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/install")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

# Set default install directory permissions.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/Users/milenavilcinskaite/micromamba/envs/ros_env/bin/llvm-objdump")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/tiago_tutorials/play_with_sensors/catkin_generated/installspace/play_with_sensors.pc")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/play_with_sensors/cmake" TYPE FILE FILES
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/tiago_tutorials/play_with_sensors/catkin_generated/installspace/play_with_sensorsConfig.cmake"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/tiago_tutorials/play_with_sensors/catkin_generated/installspace/play_with_sensorsConfig-version.cmake"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/play_with_sensors" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/tiago_tutorials/play_with_sensors/package.xml")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/play_with_sensors" TYPE PROGRAM FILES
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/tiago_tutorials/play_with_sensors/scripts/current_play.py"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/tiago_tutorials/play_with_sensors/scripts/force_torque_play.py"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/tiago_tutorials/play_with_sensors/scripts/image_play.py"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/tiago_tutorials/play_with_sensors/scripts/imu_play.py"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/tiago_tutorials/play_with_sensors/scripts/laser_play.py"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/tiago_tutorials/play_with_sensors/scripts/rgbd_play.py"
    )
endif()

