%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  		Session 3: Book Discussion Minidialogs	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Opinion			   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(book_discussion_opinion, [type=placeholder]).
move(book_discussion_opinion, s1, say).
text(book_discussion_opinion, s1, "Laten we nu verder gaan en praten over het boek! Ik heb het boek ook gelezen. Fantastisch.").
next(book_discussion_opinion, s1, "true", s2).

move(book_discussion_opinion, s2, question).
moveConfig(book_discussion_opinion, s2, [type=yesno, context='answer_yesno']).
text(book_discussion_opinion, s2, "Mag ik beginnen door te vertellen wat ik van jou boek vond?").
next(book_discussion_opinion, s2, 'answer_yes', s3).
next(book_discussion_opinion, s2, 'answer_no', s2_no).
next(book_discussion_opinion, s2, 'answer_dontknow', s2_no).
next(book_discussion_opinion, s2, 'fail', s2_no).

move(book_discussion_opinion, s3, say).
text(book_discussion_opinion, s3, "Laat ik even vertellen wat ik er van vond.").
next(book_discussion_opinion, s3, "true", s4).

move(book_discussion_opinion, s4, say).
placeholder_text(book_discussion_opinion, s4, llm_book_opinion).
next(book_discussion_opinion, s4, "true", s5).

move(book_discussion_opinion, s2_no, say).
text(book_discussion_opinion, s2_no, "Geen probleem, ik hoor graag eerst jouw gedachten!").
next(book_discussion_opinion, s2_no, "true", s2_no_1).

moveConfig(book_discussion_opinion, s2_no_1, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_opinion]).
text(book_discussion_opinion, s2_no_1, "Wat vind jij eigenlijk van het boek %first_name%?").
next(book_discussion_opinion, s2_no_1, "success", s6).
next(book_discussion_opinion, s2_no_1, "fail", s2_no_1_f).

move(book_discussion_opinion, s5, question).
moveConfig(book_discussion_opinion, s5, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(book_discussion_opinion, s5, "En jij %first_name%, wat vond jij ervan? Was er een deel dat je bijzonder interessant vond?").
next(book_discussion_opinion, s5, "success", s6).
next(book_discussion_opinion, s5, "fail", s2_no_1_f).

move(book_discussion_opinion, s6, say).
text(book_discussion_opinion, s6, "Bizar Interessant!").
next(book_discussion_opinion, s6, "true", s8).

move(book_discussion_opinion, s2_no_1_f, say).
text(book_discussion_opinion, s2_no_1_f, "Bizar!").
next(book_discussion_opinion, s2_no_1_f, "true", s8).

moveConfig(book_discussion_opinion, s8, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_opinion]).
text(book_discussion_opinion, s8, "Waarom vond je dat deel van het boek aansprekend?").
next(book_discussion_opinion, s8, "success", s9).
next(book_discussion_opinion, s8, "fail", s9).

move(book_discussion_opinion, s9, say).
text(book_discussion_opinion, s9, "Ik snap wat je bedoelt.").
next(book_discussion_opinion, s9, "true", s10).

move(book_discussion_opinion, s10, say).
text(book_discussion_opinion, s10, "Dank je wel voor het delen! Ik vind het echt leuk om te horen wat jou aantrekt in dit boek.").


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Interest Discussion		   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(book_discussion_interest, [type=placeholder]).

move(book_discussion_interest, s1, say).
placeholder_text(book_discussion_interest, s1, llm_interest_observation).
next(book_discussion_interest, s1, "true", s2).

move(book_discussion_interest, s2, question).
moveConfig(book_discussion_interest, s2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_discussion_interest]).
placeholder_text(book_discussion_interest, s2, llm_interest_question).
next(book_discussion_interest, s2, "success", s3).
next(book_discussion_interest, s2, "fail", s3f).

move(book_discussion_interest, s3, say).
text(book_discussion_interest, s3, "Wat goed om te weten joh.").
next(book_discussion_interest, s3, "true", s4).

move(book_discussion_interest, s3f, say).
text(book_discussion_interest, s3f, "Oke!").
next(book_discussion_interest, s3, "true", s4).

move(book_discussion_interest, s4, say).
text(book_discussion_interest, s4, "En wat betreft het boek").
next(book_discussion_interest, s4, "true", s5).

move(book_discussion_interest, s5, question).
moveConfig(book_discussion_interest, s5, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_discussion_content_1]).
placeholder_text(book_discussion_interest, s5, llm_content_question_1).
next(book_discussion_interest, s5, "success", s6).
next(book_discussion_interest, s5, "fail", s6).

move(book_discussion_interest, s6, say).
text(book_discussion_interest, s6, "Bizar!").
next(book_discussion_interest, s6, "true", s7).

move(book_discussion_interest, s7, question).
moveConfig(book_discussion_interest, s7, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_discussion_content_1]).
placeholder_text(book_discussion_interest, s7, llm_content_question_1_follow_up).
next(book_discussion_interest, s7, "success", s8).
next(book_discussion_interest, s7, "fail", s8).

move(book_discussion_interest, s8, say).
text(book_discussion_interest, s8, "Bizar!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Interest Humor		   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(book_discussion_humor, [type=placeholder]).

move(book_discussion_humor, s1, say).
text(book_discussion_humor, s1, "Weetje wat me ook opviel.").
next(book_discussion_humor, s1, "true", s2).

move(book_discussion_humor, s2, say).
placeholder_text(book_discussion_humor, s2, llm_humor_observation).
next(book_discussion_humor, s2, "true", s3).

move(book_discussion_humor, s3, say).
text(book_discussion_humor, s3, "Dat doet me denken aan een flauwe grap die ik vorige week hoorde.").
next(book_discussion_humor, s3, "true", s4).

move(book_discussion_humor, s4, say).
placeholder_text(book_discussion_humor, s4, llm_humor_oneliner).
next(book_discussion_humor, s4, "true", s5).

move(book_discussion_humor, s5, say).
audio(book_discussion_humor, s5, file, "resources/sounds/badum_tss.wav").
next(book_discussion_humor, s5, "true", s6).

move(book_discussion_humor, s6, say).
text(book_discussion_humor, s6, "Flauw hè. Maar nog even over het boek").
next(book_discussion_humor, s6, "true", s7).

move(book_discussion_humor, s7, question).
moveConfig(book_discussion_humor, s7, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_discussion_content_2]).
placeholder_text(book_discussion_humor, s7, llm_content_question_2).
next(book_discussion_humor, s7, "success", s8).
next(book_discussion_humor, s7, "fail", s8).

move(book_discussion_humor, s8, say).
text(book_discussion_humor, s8, "Facinerend").
next(book_discussion_humor, s8, "true", s9).

move(book_discussion_humor, s9, question).
moveConfig(book_discussion_humor, s9, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_discussion_content_2]).
placeholder_text(book_discussion_humor, s9, llm_content_question_2_follow_up).
next(book_discussion_humor, s9, "success", s10).
next(book_discussion_humor, s9, "fail", s10).

move(book_discussion_humor, s10, say).
text(book_discussion_humor, s10, "Bizar!").

