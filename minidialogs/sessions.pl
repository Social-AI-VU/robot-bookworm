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
sessionDesign(bookworm_intervention_4, [general_wakeup, greeting_4, discussion_favorites, discussion_humor, connections_summary, session4, general_rest]).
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
multiSessionDesign(bookworm_pilot, [bookworm_pilot_1, bookworm_pilot_2, bookworm_pilot_3, bookworm_pilot_4, bookworm_pilot_5]).
sessionDesign(bookworm_pilot_1, [general_wakeup, greeting_1, tutorial, interest_hobbies, secret_handshake_maken, general_rest]).
sessionDesign(bookworm_pilot_2, [general_wakeup, backstory_bookworm, book_preferences, goodbye_1_intervention, general_rest]).
sessionDesign(bookworm_pilot_3, [general_wakeup, [placeholder='generated_book_motivation'], first_connections, [placeholder='generated_book_hook'], general_rest]).
sessionDesign(bookworm_pilot_4, [general_wakeup, implementation_intention, general_rest]).
sessionDesign(bookworm_pilot_5, [general_wakeup, [placeholder='generated_book_opinion'], [placeholder='generated_book_interest'], [placeholder='generated_book_humor'], general_rest]).



%%%            'id': 'generated_book_hook', 'minidialog_template_id': 'book_hook',

%%%            'id': 'generated_book_opinion', 'minidialog_template_id': 'book_discussion_opinion',
      
%%%            'minidialog_template_id': 'book_discussion_interest',
%%%            'llm_interest_observation'
%%%            'llm_interest_question'
%%%            'llm_content_question_1'
%%%            'llm_content_question_1_follow_up'

%%%            'id': 'generated_book_humor', 'minidialog_template_id': 'book_discussion_humor',
%%%            'llm_humor_observation'
%%%            'llm_humor_oneliner'
%%%            'llm_content_question_2'
%%%            'llm_content_question_2_follow_up'

%%%        ++     llm_connections_summary +    llm_joke_question + llm_joke_punchline

