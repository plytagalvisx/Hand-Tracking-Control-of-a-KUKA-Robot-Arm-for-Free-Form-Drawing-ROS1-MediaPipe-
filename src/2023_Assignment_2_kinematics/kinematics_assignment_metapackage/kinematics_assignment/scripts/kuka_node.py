#! /usr/bin/env python3

"""
    This node publishes the joint states to make a given trajectory with the KUKA's end-effector
"""

import rospy
import math
import json
import random
import importlib
import numpy as np

import IK_functions
from sensor_msgs.msg import JointState
from std_srvs.srv import EmptyResponse, EmptyRequest, Empty

from visualization_msgs.msg import Marker, MarkerArray
from geometry_msgs.msg import Point

from std_msgs.msg import Float32MultiArray, Float32, Bool


class KukaHandTeleopNode:
    def __init__(self):
        rospy.init_node("kuka_node")

        self.rate = rospy.Rate(30)

        self.base_frame = "lwr_base_link"
        self.desired_orientation = [[0, 0, -1], [0, 1, 0], [1, 0, 0]]

        self.current_q = [0, 1.12, 0, 1.71, 0, 1.84, 0]

        self.joint_names = [
            'lwr_a1_joint', 'lwr_a1_joint_stiffness',
            'lwr_a2_joint', 'lwr_a2_joint_stiffness',
            'lwr_e1_joint', 'lwr_e1_joint_stiffness',
            'lwr_a3_joint', 'lwr_a3_joint_stiffness',
            'lwr_a4_joint', 'lwr_a4_joint_stiffness',
            'lwr_a5_joint', 'lwr_a5_joint_stiffness',
            'lwr_a6_joint', 'lwr_a6_joint_stiffness'
        ]

        self.joint_msg = JointState()
        self.joint_msg.name = self.joint_names

        topic_name = rospy.get_param('~topic_name', 'controller/joint_states')
        self.publisher = rospy.Publisher(topic_name, JointState, queue_size=10)

        self.marker_pub = rospy.Publisher("kuka_drawing", Marker, queue_size=1)
        # self.marker = self.create_marker()
        
        self.stroke_id = 0
        self.was_drawing = False
        self.current_marker = self.create_marker(self.stroke_id)

        # hand-driven state
        self.right_xy = None
        self.right_z_delta = 0.0
        self.draw_enabled = False

        # filtered hand state
        self.xy_filtered = None
        self.z_filtered = 0.0
        self.alpha = 0.2

        # safe workspace bounds for end-effector
        # tune these for your KUKA setup in RViz
        #self.x_min = -0.30
        #self.x_max = -0.12
        #self.y_min = -0.20
        #self.y_max = 0.20
        #self.z_min = 0.60
        #self.z_max = 0.88
        # self.z_nominal = 0.74
        
        # hand front/back -> robot x
        # self.x_min = -0.30
        # self.x_max = -0.14
        
        # # hand left/right -> robot y
        # self.y_min = -0.18
        # self.y_max = 0.18
        
        # # hand up/down -> robot z
        # self.z_min = 0.65
        # self.z_max = 0.84
        

        self.x_min = -0.38
        self.x_max = -0.06
        self.y_min = -0.36
        self.y_max = 0.36
        self.z_min = 0.55
        self.z_max = 0.93

        rospy.Subscriber("/hand/right_xy", Float32MultiArray, self.right_xy_cb)
        rospy.Subscriber("/hand/right_z_delta", Float32, self.right_z_cb)
        rospy.Subscriber("/hand/draw_enable", Bool, self.draw_cb)

        self.service = rospy.Service("restart", Empty, self.restart)

        self.restart(EmptyRequest())

    def create_marker(self, marker_id):
        marker = Marker()
        marker.header.frame_id = self.base_frame
        marker.ns = "kuka_ink"
        marker.id = marker_id
        marker.type = Marker.LINE_STRIP
        marker.action = Marker.ADD
        marker.scale.x = 0.005
        marker.color.r = 1.0
        marker.color.g = 0.0
        marker.color.b = 0.0
        marker.color.a = 1.0
        marker.pose.orientation.w = 1.0
        marker.points = []
        return marker
    
    def clamp(self, val, vmin, vmax):
        return max(vmin, min(vmax, val))

    def smooth_xy(self, xy):
        xy = np.array(xy, dtype=float)
        if self.xy_filtered is None:
            self.xy_filtered = xy
        else:
            self.xy_filtered = self.alpha * xy + (1.0 - self.alpha) * self.xy_filtered
        return self.xy_filtered

    def smooth_z(self, z):
        self.z_filtered = self.alpha * z + (1.0 - self.alpha) * self.z_filtered
        return self.z_filtered
        
    def map_hand_to_workspace(self):
        if self.right_xy is None:
            return None

        xy = self.smooth_xy(self.right_xy)
        z_proxy = self.smooth_z(self.right_z_delta)

        u = self.clamp(float(xy[0]), 0.0, 1.0)   # image left/right
        v = self.clamp(float(xy[1]), 0.0, 1.0)   # image up/down

        # hand front/back -> robot front/back
        # tune gain as needed
        z_proxy_norm = self.clamp(0.5 + 1.5 * z_proxy, 0.0, 1.0)
        x = self.x_min + z_proxy_norm * (self.x_max - self.x_min)

        # hand left/right -> robot left/right
        y = self.y_min + u * (self.y_max - self.y_min)

        # hand up/down -> robot up/down
        # image y increases downward, so invert for natural control
        z = self.z_min + (1.0 - v) * (self.z_max - self.z_min)

        return [x, y, z]

    def map_hand_to_workspace2(self):
        if self.right_xy is None:
            return None

        xy = self.smooth_xy(self.right_xy)
        z_proxy = self.smooth_z(self.right_z_delta)

        u = self.clamp(float(xy[0]), 0.0, 1.0)
        v = self.clamp(float(xy[1]), 0.0, 1.0)

        # image normalized coords -> robot workspace
        x = self.x_min + u * (self.x_max - self.x_min)
        y = self.y_min + (1.0 - v) * (self.y_max - self.y_min)

        # simple z mapping from monocular proxy
        # tune gain carefully
        z = self.z_nominal + 0.25 * z_proxy
        z = self.clamp(z, self.z_min, self.z_max)

        return [x, y, z]

    def append_marker_point(self, point):
        p = Point()
        p.x = float(point[0])
        p.y = float(point[1])
        p.z = float(point[2])
        self.current_marker.points.append(p)
        self.current_marker.header.stamp = rospy.Time.now()
        self.marker_pub.publish(self.current_marker)

    def publish_joint_positions(self, q):
        q_msg = [q[0], 0, q[1], 0, q[2], 0, q[3], 0, q[4], 0, q[5], 0, q[6], 0]
        self.joint_msg.position = q_msg
        self.publisher.publish(self.joint_msg)

    def right_xy_cb(self, msg):
        if len(msg.data) >= 2:
            self.right_xy = [msg.data[0], msg.data[1]]

    def right_z_cb(self, msg):
        self.right_z_delta = msg.data

    def draw_cb(self, msg):
        self.draw_enabled = msg.data

    def restart(self, req):
        importlib.reload(IK_functions)
        self.current_q = [0, 1.12, 0, 1.71, 0, 1.84, 0]
        self.publish_joint_positions(self.current_q)

        # clear all old markers in RViz
        delete_marker = Marker()
        delete_marker.header.frame_id = self.base_frame
        delete_marker.ns = "kuka_ink"
        delete_marker.action = Marker.DELETEALL
        self.marker_pub.publish(delete_marker)

        self.stroke_id = 0
        self.was_drawing = False
        self.current_marker = self.create_marker(self.stroke_id)

        # self.current_marker.points = []
        # self.current_marker.header.stamp = rospy.Time.now()
        # self.marker_pub.publish(self.current_marker)

        self.xy_filtered = None
        self.z_filtered = 0.0

        return EmptyResponse()

    def run(self):
        while not rospy.is_shutdown():
            target_point = self.map_hand_to_workspace()

            if target_point is not None:
                try:
                    q = IK_functions.kuka_IK(target_point, self.desired_orientation, self.current_q)
                    self.current_q = q
                    self.publish_joint_positions(q)

                    # start a new (drawing) stroke when draw is enabled again
                    if self.draw_enabled and not self.was_drawing:
                        self.stroke_id += 1
                        self.current_marker = self.create_marker(self.stroke_id)

                    if self.draw_enabled:
                        self.append_marker_point(target_point)

                    self.was_drawing = self.draw_enabled

                except Exception as e:
                    rospy.logwarn("IK failed: %s", str(e))

            self.rate.sleep()


if __name__ == '__main__':
    node = KukaHandTeleopNode()
    node.run()
