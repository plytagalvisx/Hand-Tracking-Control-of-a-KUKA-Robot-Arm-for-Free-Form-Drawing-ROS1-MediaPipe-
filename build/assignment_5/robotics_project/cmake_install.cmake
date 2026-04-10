# Install script for directory: /Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project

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
  include("/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/robotics_project/catkin_generated/safe_execute_install.cmake")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/robotics_project/srv" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/srv/MoveHead.srv")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/robotics_project/action" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/action/PickUpPose.action")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/robotics_project/msg" TYPE FILE FILES
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/robotics_project/msg/PickUpPoseAction.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/robotics_project/msg/PickUpPoseActionGoal.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/robotics_project/msg/PickUpPoseActionResult.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/robotics_project/msg/PickUpPoseActionFeedback.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/robotics_project/msg/PickUpPoseGoal.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/robotics_project/msg/PickUpPoseResult.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/robotics_project/msg/PickUpPoseFeedback.msg"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/robotics_project/cmake" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/robotics_project/catkin_generated/installspace/robotics_project-msg-paths.cmake")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/include/robotics_project")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/roseus/ros" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/roseus/ros/robotics_project")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/common-lisp/ros" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/common-lisp/ros/robotics_project")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/gennodejs/ros" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/gennodejs/ros/robotics_project")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  execute_process(COMMAND "/Users/milenavilcinskaite/micromamba/envs/ros_env/bin/python" -m compileall "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/lib/python3.11/site-packages/robotics_project")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/python3.11/site-packages" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/lib/python3.11/site-packages/robotics_project" REGEX "/\\_\\_init\\_\\_\\.py$" EXCLUDE REGEX "/\\_\\_init\\_\\_\\.pyc$" EXCLUDE)
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/python3.11/site-packages" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/lib/python3.11/site-packages/robotics_project" FILES_MATCHING REGEX "/users/milenavilcinskaite/downloads/ros1_kuka_ws/devel/lib/python3\\.11/site-packages/robotics_project/.+/__init__.pyc?$")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/robotics_project" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/include/robotics_project/SphericalGraspConfig.h")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  execute_process(COMMAND "/Users/milenavilcinskaite/micromamba/envs/ros_env/bin/python" -m compileall "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/lib/python3.11/site-packages/robotics_project/cfg")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/python3.11/site-packages/robotics_project" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/lib/python3.11/site-packages/robotics_project/cfg")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/robotics_project/catkin_generated/installspace/robotics_project.pc")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/robotics_project/cmake" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/robotics_project/catkin_generated/installspace/robotics_project-msg-extras.cmake")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/robotics_project/cmake" TYPE FILE FILES
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/robotics_project/catkin_generated/installspace/robotics_projectConfig.cmake"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/robotics_project/catkin_generated/installspace/robotics_projectConfig-version.cmake"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/robotics_project" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/package.xml")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/robotics_project" TYPE DIRECTORY FILES
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/launch"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/config"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/robotics_project" TYPE PROGRAM FILES
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/scripts/state_machines/sm_students.py"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/scripts/behaviour_trees/bt_students.py"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/scripts/utils/poses_pub.py"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/scripts/utils/gazebo_models_hdl.py"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/scripts/utils/grasps_server.py"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/scripts/utils/manipulation_client.py"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/robotics_project/scripts/utils/manipulation_server.py"
    )
endif()

