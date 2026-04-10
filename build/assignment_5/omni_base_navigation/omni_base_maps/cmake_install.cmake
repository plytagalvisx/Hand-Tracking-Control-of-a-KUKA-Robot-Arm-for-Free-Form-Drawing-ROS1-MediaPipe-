# Install script for directory: /Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/omni_base_navigation/omni_base_maps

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
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/omni_base_navigation/omni_base_maps/catkin_generated/installspace/omni_base_maps.pc")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/omni_base_maps/cmake" TYPE FILE FILES
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/omni_base_navigation/omni_base_maps/catkin_generated/installspace/omni_base_mapsConfig.cmake"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/omni_base_navigation/omni_base_maps/catkin_generated/installspace/omni_base_mapsConfig-version.cmake"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/omni_base_maps" TYPE FILE FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/omni_base_navigation/omni_base_maps/package.xml")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/omni_base_maps/configurations" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/omni_base_navigation/omni_base_maps/configurations/")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/omni_base_maps/buildings" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/omni_base_navigation/omni_base_maps/buildings/")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/omni_base_maps" TYPE DIRECTORY FILES "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/omni_base_navigation/omni_base_maps/config")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/omni_base_maps" TYPE FILE FILES
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/omni_base_navigation/omni_base_maps/building_description.yaml"
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/omni_base_navigation/omni_base_maps/building.yaml"
    )
endif()

