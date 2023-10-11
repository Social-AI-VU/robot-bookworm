%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      SESSION DESIGN                       %%%
%%% 	  Session templates and multi-session design	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Kinderboekenweek		                           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
multiSessionDesign(kinderboekenweek_individual, [kinderboekenweek_individual]).
sessionDesign(kinderboekenweek_individual, [general_wakeup, kinderboekenweek_individual, general_rest]).

multiSessionDesign(kinderboekenweek_groep5, [kinderboekenweek_groep5]).
%sessionDesign(kinderboekenweek_groep5, [general_wakeup, bookworm_class_5_elm1, bookworm_class_5_elm2, general_rest]).
%sessionDesign(kinderboekenweek_groep5, [general_wakeup, bookworm_class_5_elm1, bookworm_class_5_elm2, bookworm_class_5_elm3, bookworm_class_5_elm4, bookworm_class_5_elm5, bookworm_class_5_elm7, general_rest]).
sessionDesign(kinderboekenweek_groep5, [general_wakeup, bookworm_class_5_elm5, bookworm_class_5_elm7  general_rest]).


%multiSessionDesign(kinderboekenweek_groep6, [kinderboekenweek_groep6]).
%sessionDesign(kinderboekenweek_groep6, [general_wakeup, bookworm_class_elm1, general_rest]).

%multiSessionDesign(kinderboekenweek_groep7, [kinderboekenweek_groep7]).
%sessionDesign(kinderboekenweek_groep7, [general_wakeup, bookworm_class_7_elm1, bookworm_class_7_elm2, bookworm_class_7_elm3, bookworm_class_7_elm4, bookworm_class_7_elm5, bookworm_class_7_elm7, general_rest]).
%sessionDesign(kinderboekenweek_groep7, [general_wakeup, bookworm_class_7_elm5, bookworm_class_7_elm7, general_rest]).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Test Suite			                           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%multiSessionDesign(test, [testing_short, test_chocolate]).
%sessionDesign(cocreation_1, [humor_demo_young, test_color, general_rest]).
%sessionDesign(experiment_1, [experiment_g, test_color, general_rest]).
%sessionDesign(test_chocolate, [general_wakeup, test_chocolate, test_color, general_rest]).

%multiSessionDesign(experiment_groep_8, [experiment_this]).
%sessionDesign(experiment_this, [general_wakeup, group8_intro]).
%sessionDesign(experiment_this, [general_wakeup, group7_intro, group7_joke1_1, group8_joke1_2, group8_joke1_3, group8_joke2_1, group8_joke2_2, group8_joke3_1, group8_joke3_2, group8_end]).
%sessionDesign(experiment_this, [general_wakeup, group_7_joke_2, group_7_end]).

% sessionDesign(testing_complete, [general_wakeup, test_chocolate, test_color, test_color2, test_sound, test_sound2, test_animation, test_leds, test_leds_anim, test_posture, test_motion, test_motion_file, general_rest]).
% sessionDesign(testing_short, [general_wakeup, test_color, general_rest]).
% sessionDesign(testing_stop_led, [general_wakeup, test_stop_led, general_rest]).
% sessionDesign(testing_short_pepper, [general_wakeup_pepper, test_color, general_rest_pepper]).

%multiSessionDesign(motion_creation, [motion_creation_1]).
%sessionDesign(motion_creation_1, [general_wakeup, create_motion, test_motion_file, general_rest]).

%21.06
%multiSessionDesign(experiment_1, [experiment_this]).
%sessionDesign(experiment_this, [general_wakeup, experiment_g, general_rest]).


% CONTROL
%multiSessionDesign(experiment_control, [experiment_this]).
%sessionDesign(experiment_this, [general_wakeup, control_joke1_2, control_joke_2_1, control_joke3_1, control_joke3_2, control_joke3_3, control_joke_end]).
%sessionDesign(experiment_this, [general_wakeup, control_intro, control_joke1_1, control_joke1_2, control_joke_2_1, control_joke3_1, control_joke3_2, control_joke3_3, control_joke_end]).
%sessionDesign(experiment_this, [general_wakeup, control_joke1_1, control_joke1_2, control_joke_end]).
%sessionDesign(experiment_this, [general_wakeup, control_joke3_3]).
%sessionDesign(experiment_this, [general_wakeup, control_intro, control_joke1_1, control_joke1_2, control_joke_2_1, control_joke3_1, control_joke3_2, control_joke3_3, control_joke_end]).

% MOTION CREATION
%multiSessionDesign(motion_creation, [motion_creation_1]).
%sessionDesign(motion_creation_1, [general_wakeup, create_motion, test_motion_file, general_rest]).

% GROUP 7
%multiSessionDesign(experiment_groep_7, [experiment_this]).
%sessionDesign(experiment_this, [general_wakeup, group_7_joke_3_2, group_7_joke_3_3, group_7_joke_3_4, group_7_end]).
%sessionDesign(experiment_this, [general_wakeup, group_7_joke_2, group_7_joke_2_2, group_7_joke_3_1, group_7_joke_3_2, group_7_joke_3_3, group_7_joke_3_4, group_7_end]).
%sessionDesign(experiment_this, [general_wakeup, group_7_joke_3_1, group_7_joke_3_2, group_7_joke_3_3, group_7_joke_3_4]).
%sessionDesign(experiment_this, [group_7_joke_1_1, group_7_joke_1_2, group_7_joke_2, group_7_joke_2_2, group_7_joke_3_1, group_7_joke_3_2, group_7_joke_3_3, group_7_joke_3_4, group7_end, general_rest]).
%sessionDesign(experiment_this, [general_wakeup, group_7_intro, group_7_joke_1_1, group_7_joke_1_2, group_7_joke_2, group_7_joke_2_2, group_7_joke_3_1, group_7_joke_3_2, group_7_joke_3_3, group_7_joke_3_4, group7_end, general_rest]).


% GROUP 8
%multiSessionDesign(experiment_groep_8, [experiment_this]).
%sessionDesign(experiment_this, [general_wakeup, group8_joke3_1, group8_joke3_2]).
%sessionDesign(experiment_this, [general_wakeup, group8_joke3_1, general_rest]).
%sessionDesign(experiment_this, [general_wakeup, group8_intro, group8_joke1_1, group8_joke1_2, group8_joke1_3, group8_joke2_1, group8_joke2_2, group8_joke3_1, group8_end, general_rest]).

% GROUP 6
%multiSessionDesign(experiment_groep_6, [experiment_this]).
%sessionDesign(experiment_this, [general_wakeup, group8_joke3_1, group8_joke3_2]).
%sessionDesign(experiment_this, [general_wakeup, group8_joke3_1, general_rest])
%sessionDesign(experiment_this, [general_wakeup, group_6_intro, group_6_joke_1_1, group_6_joke_1_2, group_6_end, general_rest]).
%sessionDesign(experiment_this, [general_wakeup, group_6_joke_3_2, group_6_end, general_rest]).
%sessionDesign(experiment_this, [general_wakeup, group_6_intro, group_6_joke_1_1, group_6_joke_1_2, group_6_joke_2_1, group_6_joke_2_2, group_6_joke_2_3, group_6_joke_3_1, group_6_joke_3_2, group_6_end, general_rest]).

% GROUP 5
%multiSessionDesign(experiment_groep_5, [experiment_this]).
%sessionDesign(experiment_this, [general_wakeup, group_5_intro, group_5_joke_1_1, group_5_joke_1_2, group_5_joke_2_1, group_5_joke_2_2, group_5_joke_3_1, group_5_joke_3_2, group_5_end, general_rest]).
%sessionDesign(experiment_this, [general_wakeup, group_5_joke_2_2, group_5_joke_3_1, group_5_joke_3_2, group_5_end, general_rest]).
%sessionDesign(experiment_this, [general_wakeup, group_5_joke_3_1, group_5_joke_3_2, group_5_end, general_rest]).
%sessionDesign(experiment_this, [general_wakeup, group_5_joke_2_2, group_5_joke_3_1, group_5_joke_3_2, group_5_end, general_rest]).
%sessionDesign(experiment_this, [general_wakeup, group_5_intro, group_5_joke_1_1, group_5_joke_1_2, group_5_joke_2_1, group_5_joke_2_2, group_5_joke_3_1, group_5_joke_3_2, group_5_end, general_rest]).


% CONTROL
%multiSessionDesign(experiment_control, [experiment_this]).
%sessionDesign(experiment_this, [general_wakeup, control_joke1_2, control_joke_2_1, control_joke3_1, control_joke3_2, control_joke3_3, control_joke_end]).
%sessionDesign(experiment_this, [general_wakeup, control_intro, control_joke1_1, control_joke1_2, control_joke_2_1, control_joke3_1, control_joke3_2, control_joke3_3, control_joke_end]).
%sessionDesign(experiment_this, [general_wakeup, control_joke1_1, control_joke1_2, control_joke_end]).
%sessionDesign(experiment_this, [general_wakeup, control_joke3_3, control_joke_end, general_rest]).
%sessionDesign(experiment_this, [general_wakeup, control_intro, control_joke1_1, control_joke1_2, control_joke1_3, control_joke_2_1, control_joke3_1, control_joke3_2, control_joke3_3, control_joke_end, general_rest]).



