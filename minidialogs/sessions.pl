%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      SESSION DESIGN                       %%%
%%% 	  Session templates and multi-session design	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Bookworm			                           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Intervention condition
multiSessionDesign(bookworm_intervention, [bookworm_intervention_1, bookworm_intervention_2, bookworm_intervention_3, bookworm_intervention_4]).
sessionDesign(bookworm_intervention_1, [general_wakeup, greeting_1, tutorial, interest_hobbies, backstory_bookworm, book_preferences, interest_sports, interest_animals, interest_movies, secret_handshake_maken, goodbye_1_intervention, general_rest]).
sessionDesign(bookworm_intervention_2, [general_wakeup, greeting_2, [placeholder='generated_book_motivation'], co_reading, first_connections, interest_family, implementation_intention, [placeholder='generated_book_hook'], goodbye_2, general_rest]).
sessionDesign(bookworm_intervention_3, [general_wakeup, greeting_3, transition_books, reading_progress, book_connections, book_discussions, [placeholder='generated_book_opinion'], [placeholder='generated_book_interest'], [placeholder='generated_book_humor'], reading_strategy_tips, general_rest]).
sessionDesign(bookworm_intervention_4, [general_wakeup, session4, general_rest]).
%
% Control condition 
multiSessionDesign(bookworm_control, [bookworm_control_1, bookworm_control_2, bookworm_control_3, bookworm_control_4]).
sessionDesign(bookworm_control_1, [general_wakeup, greeting_1, tutorial, interest_hobbies, robot_kan_dromen, droom_op_bestelling, interest_sports, interest_animals, interest_movies, secret_handshake_maken, goodbye_1_control, general_rest]).
sessionDesign(bookworm_control_2, [general_wakeup, greeting_2, book_presentation_control, autonome_droom, interest_family, implementation_intention_control, goodbye_2, general_rest]).
sessionDesign(bookworm_control_3, [general_wakeup, general_rest]).
sessionDesign(bookworm_control_4, [general_wakeup, general_rest]).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Test Suite			                           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

multiSessionDesign(general_test, [testing_short]).
sessionDesign(testing_short, [general_wakeup, test_color, general_rest]).

multiSessionDesign(test_placeholder, [test_placeholder]).
sessionDesign(test_placeholder, [general_wakeup,  [placeholder='generated_book_motivation'], [placeholder='generated_book_hook'], general_rest]).

multiSessionDesign(test, [feature_test]).
sessionDesign(feature_test, [general_wakeup, implementation_intention, general_rest]).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Pilot			                           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
multiSessionDesign(bookworm_intervention, [bookworm_pilot_1, bookworm_pilot_2, bookworm_pilot_3, bookworm_pilot_4]).
sessionDesign(bookworm_pilot_1, [general_wakeup, greeting_1, tutorial, interest_hobbies, backstory_bookworm, book_preferences, secret_handshake_maken, goodbye_1_intervention, general_rest]).
sessionDesign(bookworm_pilot_2, [general_wakeup, greeting_2, [placeholder='generated_book_motivation'], first_connections, implementation_intention, [placeholder='generated_book_hook'], goodbye_2, general_rest]).
sessionDesign(bookworm_pilot_3, [general_wakeup, greeting_3, transition_books, reading_progress, book_connections, book_discussions, [placeholder='generated_book_opinion'], [placeholder='generated_book_interest'], [placeholder='generated_book_humor'], reading_strategy_tips, general_rest]).
sessionDesign(bookworm_pilot_4, [general_wakeup, session4, general_rest]).



