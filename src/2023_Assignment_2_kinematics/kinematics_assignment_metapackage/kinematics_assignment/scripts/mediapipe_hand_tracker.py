#!/usr/bin/env python3
import cv2
import rospy
import numpy as np
from std_msgs.msg import Float32MultiArray, Float32, Bool

import mediapipe as mp

class HandTrackerNode:
    def __init__(self):
        rospy.init_node("hand_tracker_node")

        self.pub_right_xy = rospy.Publisher("/hand/right_xy", Float32MultiArray, queue_size=1)
        self.pub_right_z_delta = rospy.Publisher("/hand/right_z_delta", Float32, queue_size=1)
        self.pub_draw_enable = rospy.Publisher("/hand/draw_enable", Bool, queue_size=1)

        # stream_url = "udp://@:1234"
        # self.cap = cv2.VideoCapture(stream_url, cv2.CAP_FFMPEG)
        self.cap = cv2.VideoCapture(0)

        self.mp_hands = mp.solutions.hands
        self.mp_draw = mp.solutions.drawing_utils

        self.hands = self.mp_hands.Hands(
            #static_image_mode=False,
            max_num_hands=2,
            model_complexity=0,
            min_detection_confidence=0.5,
            min_tracking_confidence=0.5
        )

        self.rate = rospy.Rate(30)

        self.prev_draw_state = False
        self.draw_counter = 0
        self.draw_required_frames = 3


    def palm_center(self, lms):
        ids = [0, 5, 9, 13, 17]  # wrist + MCPs
        pts = np.array([[lms[i].x, lms[i].y] for i in ids], dtype=np.float32)
        return np.mean(pts, axis=0)

    def right_hand_depth_proxy(self, lms):
        # crude monocular proxy: average fingertip y relative to wrist
        wrist_y = lms[0].y
        tip_ids = [8, 12, 16, 20]
        avg_tip_y = np.mean([lms[i].y for i in tip_ids])
        return float(wrist_y - avg_tip_y)

    def left_hand_open_score(self, lms):
        wrist = np.array([lms[0].x, lms[0].y], dtype=np.float32)
        tip_ids = [8, 12, 16, 20]
        dists = []
        for i in tip_ids:
            p = np.array([lms[i].x, lms[i].y], dtype=np.float32)
            dists.append(np.linalg.norm(p - wrist))
        return float(np.mean(dists))

    def run(self):
        while not rospy.is_shutdown():
            ok, frame = self.cap.read()
            
            if not ok:
                self.rate.sleep()
                continue

            frame = cv2.flip(frame, 1)  # mirror view
            rgb = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)
            result = self.hands.process(rgb)

            right_xy = None
            right_z_delta = 0.0
            draw_enable = self.prev_draw_state

            if result.multi_hand_landmarks and result.multi_handedness:
                for lm_set, handedness in zip(result.multi_hand_landmarks, result.multi_handedness):
                    label = handedness.classification[0].label  # "Left" or "Right"
                    lms = lm_set.landmark

                    self.mp_draw.draw_landmarks(frame, lm_set, self.mp_hands.HAND_CONNECTIONS)

                    if label == "Right":
                        c = self.palm_center(lms)
                        right_xy = c
                        right_z_delta = self.right_hand_depth_proxy(lms)

                    elif label == "Left":
                        score = self.left_hand_open_score(lms)

                        # hysteresis for stable draw toggle
                        if score > 0.22:
                            candidate = True
                        elif score < 0.18:
                            candidate = False
                        else:
                            candidate = self.prev_draw_state

                        if candidate == self.prev_draw_state:
                            self.draw_counter = 0
                        else:
                            self.draw_counter += 1
                            if self.draw_counter >= self.draw_required_frames:
                                self.prev_draw_state = candidate
                                self.draw_counter = 0

                        draw_enable = self.prev_draw_state

                        cv2.putText(
                            frame,
                            f"LEFT draw={draw_enable} score={score:.3f}",
                            (10, 30),
                            cv2.FONT_HERSHEY_SIMPLEX,
                            0.7,
                            (0, 255, 0),
                            2
                        )

            if right_xy is not None:
                xy_msg = Float32MultiArray()
                xy_msg.data = [float(right_xy[0]), float(right_xy[1])]
                self.pub_right_xy.publish(xy_msg)

                z_msg = Float32(data=float(right_z_delta))
                self.pub_right_z_delta.publish(z_msg)

                cv2.putText(
                    frame,
                    f"RIGHT x={right_xy[0]:.2f} y={right_xy[1]:.2f} z_proxy={right_z_delta:.3f}",
                    (10, 60),
                    cv2.FONT_HERSHEY_SIMPLEX,
                    0.7,
                    (255, 0, 0),
                    2
                )

            self.pub_draw_enable.publish(Bool(data=draw_enable))

            cv2.imshow("MediaPipe Hand Tracker", frame)
            if cv2.waitKey(1) & 0xFF == 27:
                break

            self.rate.sleep()

        self.cap.release()
        cv2.destroyAllWindows()

if __name__ == "__main__":
    try:
        HandTrackerNode().run()
    except rospy.ROSInterruptException:
        pass
