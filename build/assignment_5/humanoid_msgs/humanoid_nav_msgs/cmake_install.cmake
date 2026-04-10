# Install script for directory: /Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/humanoid_msgs/humanoid_nav_msgs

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
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/humanoid_nav_msgs/msg" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/humanoid_msgs/humanoid_nav_msgs/msg/StepTarget.msg")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/humanoid_nav_msgs/srv" TYPE FILE FILES
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/humanoid_msgs/humanoid_nav_msgs/srv/ClipFootstep.srv"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/humanoid_msgs/humanoid_nav_msgs/srv/PlanFootsteps.srv"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/humanoid_msgs/humanoid_nav_msgs/srv/PlanFootstepsBetweenFeet.srv"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/humanoid_msgs/humanoid_nav_msgs/srv/StepTargetService.srv"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/humanoid_nav_msgs/action" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/humanoid_msgs/humanoid_nav_msgs/action/ExecFootsteps.action")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/humanoid_nav_msgs/msg" TYPE FILE FILES
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/humanoid_nav_msgs/msg/ExecFootstepsAction.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/humanoid_nav_msgs/msg/ExecFootstepsActionGoal.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/humanoid_nav_msgs/msg/ExecFootstepsActionResult.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/humanoid_nav_msgs/msg/ExecFootstepsActionFeedback.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/humanoid_nav_msgs/msg/ExecFootstepsGoal.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/humanoid_nav_msgs/msg/ExecFootstepsResult.msg"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/humanoid_nav_msgs/msg/ExecFootstepsFeedback.msg"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/humanoid_nav_msgs/cmake" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/humanoid_msgs/humanoid_nav_msgs/catkin_generated/installspace/humanoid_nav_msgs-msg-paths.cmake")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/include/humanoid_nav_msgs")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/roseus/ros" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/roseus/ros/humanoid_nav_msgs")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/common-lisp/ros" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/common-lisp/ros/humanoid_nav_msgs")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/gennodejs/ros" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/share/gennodejs/ros/humanoid_nav_msgs")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  execute_process(COMMAND "/Users/milenavilcinskaite/micromamba/envs/ros_env/bin/python" -m compileall "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/lib/python3.11/site-packages/humanoid_nav_msgs")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/python3.11/site-packages" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/devel/lib/python3.11/site-packages/humanoid_nav_msgs")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/humanoid_msgs/humanoid_nav_msgs/catkin_generated/installspace/humanoid_nav_msgs.pc")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/humanoid_nav_msgs/cmake" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/humanoid_msgs/humanoid_nav_msgs/catkin_generated/installspace/humanoid_nav_msgs-msg-extras.cmake")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/humanoid_nav_msgs/cmake" TYPE FILE FILES
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/humanoid_msgs/humanoid_nav_msgs/catkin_generated/installspace/humanoid_nav_msgsConfig.cmake"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/humanoid_msgs/humanoid_nav_msgs/catkin_generated/installspace/humanoid_nav_msgsConfig-version.cmake"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/humanoid_nav_msgs" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/humanoid_msgs/humanoid_nav_msgs/package.xml")
endif()

