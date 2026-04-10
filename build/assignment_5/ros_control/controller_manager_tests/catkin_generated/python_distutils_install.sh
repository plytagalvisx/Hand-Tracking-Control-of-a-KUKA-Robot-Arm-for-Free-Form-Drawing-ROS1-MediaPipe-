#!/bin/sh

if [ -n "$DESTDIR" ] ; then
    case $DESTDIR in
        /*) # ok
            ;;
        *)
            /bin/echo "DESTDIR argument must be absolute... "
            /bin/echo "otherwise python's distutils will bork things."
            exit 1
    esac
fi

echo_and_run() { echo "+ $@" ; "$@" ; }

echo_and_run cd "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/ros_control/controller_manager_tests"

# ensure that Python install destination exists
echo_and_run mkdir -p "$DESTDIR/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/install/lib/python3.11/site-packages"

# Note that PYTHONPATH is pulled from the environment to support installing
# into one location when some dependencies were installed in another
# location, #123.
echo_and_run /usr/bin/env \
    PYTHONPATH="/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/install/lib/python3.11/site-packages:/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/lib/python3.11/site-packages:$PYTHONPATH" \
    CATKIN_BINARY_DIR="/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build" \
    "/Users/milenavilcinskaite/micromamba/envs/ros_env/bin/python" \
    "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/src/assignment_5/ros_control/controller_manager_tests/setup.py" \
     \
    build --build-base "/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/build/assignment_5/ros_control/controller_manager_tests" \
    install \
    --root="${DESTDIR-/}" \
     --prefix="/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/install" --install-scripts="/Users/milenavilcinskaite/Downloads/ros1_kuka_ws/install/bin"
