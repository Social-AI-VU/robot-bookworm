%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Record and Play Motion 			  	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(create_motion, s1, say).
set_stiffness(create_motion, s1, ['RArm', 'LArm'], 0).
next(create_motion, s1, "true", s2a).

move(create_motion, s2a, say).
text(create_motion, s2a, "Ik ga nu tot 3 tellen en dan mag je een beweging met mij armen maken: 3, 2, 1.").
next(create_motion, s2a, "true", s2).

move(create_motion, s2, say).
record_motion(create_motion, s2, ['RArm', 'LArm'], 30000).
moveConfig(create_motion, s2, [umVariable=test_motion]).
next(create_motion, s2, "true", s3).

move(create_motion, s3, say).
text(create_motion, s3, "Dan ga ik de beweging na doen.").
next(create_motion, s3, "true", s4).


move(create_motion, s4, say).
set_stiffness(create_motion, s4, ['RArm', 'LArm'], 30000).
anim(create_motion, s4, id, test_motion).
next(create_motion, s4, "true", s5).

move(create_motion, s5, say).
go_to_posture(create_motion, s5).
text(create_motion, s5, "Gaaf hè").

%body_model = {'nao':
%                          {'Body': ['Head', 'LArm', 'LLeg', 'RLeg', 'RArm'],
%                           'Head': ['HeadYaw', 'HeadPitch'],
%                           'LArm': ['LShoulderPitch', 'LShoulderRoll', 'LElbowYaw', 'LElbowRoll', 'LWristYaw', 'LHand'],
%                           'LLeg': ['LHipYawPitch', 'LHipRoll', 'LHipPitch', 'LKneePitch', 'LAnklePitch', 'LAnkleRoll'],
%                           'RLeg': ['RHipYawPitch', 'RHipRoll', 'RHipPitch', 'RKneePitch', 'RAnklePitch', 'RAnkleRoll'],
%                           'RArm': ['RShoulderPitch', 'RShoulderRoll', 'RElbowYaw', 'RElbowRoll', 'RWristYaw',
%                                   'RHand']},
%                           }
%   return body_model[self.robot_type]

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Play Motion File			  		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(test_motion_file, s1, say).
text(test_motion_file, s1, "Kijk, ik speel nu een andere bewegingsbestand af.").
next(test_motion_file, s1, "true", s2).

move(test_motion_file, s2, say).
anim(test_motion_file, s2, file, "resources/gestures/bow.json").
next(test_motion_file, s2, "true", s3).

move(test_motion_file, s3, say).
text(test_motion_file, s3, "Heel leuk.").

