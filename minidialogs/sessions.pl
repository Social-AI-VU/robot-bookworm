%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      SESSION DESIGN                       %%%
%%% 	  Session templates and multi-session design	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Bookworm			                           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Intervention condition
multiSessionDesign(bookworm_intervention, [bookworm_intervention_1, bookworm_intervention_2, bookworm_intervention_3, bookworm_intervention_4]).
sessionDesign(bookworm_intervention_1, [general_wakeup, greeting_1, tutorial, interest_hobbies, backstory_bookworm, book_preferences, interest_sports, interest_animals, secret_handshake_maken, goodbye_1_intervention, general_rest]).
sessionDesign(bookworm_intervention_2, [general_wakeup, greeting_2, [placeholder='generated_book_motivation'], co_reading, first_connections, interest_family, implementation_intention, [placeholder='generated_book_hook'], goodbye_2, general_rest]).
sessionDesign(bookworm_intervention_3, [general_wakeup, greeting_3, book_discussion_intro, book_discussion_connections, [placeholder='generated_book_opinion'], [placeholder='generated_book_interest'], [placeholder='generated_book_humor'], gepersonaliseerde_leestip, goodbye_3, general_rest]).
sessionDesign(bookworm_intervention_4, [general_wakeup, greeting_4, [placeholder='generated_connections_summary'], [placeholder='generated_favorites'], summer_plans, reading_recommendation, goodbye_4, general_rest]).
%
% Control condition 
multiSessionDesign(bookworm_control, [bookworm_control_1, bookworm_control_2, bookworm_control_3, bookworm_control_4]).
sessionDesign(bookworm_control_1, [general_wakeup, greeting_1, tutorial, interest_hobbies, robot_kan_dromen, droom_op_bestelling, interest_sports, interest_animals, interest_movies, secret_handshake_maken, goodbye_1_control, general_rest]).
sessionDesign(bookworm_control_2, [general_wakeup, greeting_2, book_presentation_control, autonome_droom, interest_family, implementation_intention_control, lievelingseten, goodbye_2, general_rest]).
sessionDesign(bookworm_control_3, [general_wakeup, greeting_3, book_discussion_intro, [topic=eten], dromen_achtbaan, youtubefilmpjes, algemene_leestip, goodbye_3, general_rest]).
sessionDesign(bookworm_control_4, [general_wakeup, greeting_4, dagdromen_beroep, [theme=youtubefilmpjes], dromen_conclusie, summer_plans, reading_recommendation, goodbye_4, gitgeneral_rest]).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Test Suite			                           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

multiSessionDesign(general_test, [testing_short, testing_short, testing_short, testing_short]).
sessionDesign(testing_short, [general_wakeup, test_color, general_rest]).

multiSessionDesign(test_placeholder, [test_placeholder]).
sessionDesign(test_placeholder, [general_wakeup,  [placeholder='generated_book_motivation'], [placeholder='generated_book_hook'], general_rest]).

multiSessionDesign(test, [feature_test, feature_test, feature_test, feature_test]).
sessionDesign(feature_test, [general_wakeup, dagdromen_beroep, general_rest]).