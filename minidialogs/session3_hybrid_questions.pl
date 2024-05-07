%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  		Session 3: Book Discussion Minidialogs	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Opinion			   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(book_discussion_opinion, [type=placeholder]).

move(book_discussion_opinion, s1, say).
text(book_discussion_opinion, s1, "Ik heb het boek ook gelezen. Fantastisch.").
next(book_discussion_opinion, s1, "true", s2).

move(book_discussion_opinion, s2, say).
text(book_discussion_opinion, s2, "Laat ik even vertellen wat ik er van vond.").
next(book_discussion_opinion, s2, "true", s3).

move(book_discussion_opinion, s3, say).
placeholder_text(book_discussion_opinion, s3, llm_book_opinion).
next(book_discussion_opinion, s3, "true", s4).

move(book_discussion_opinion, s4, question).
moveConfig(book_discussion_opinion, s4, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_opinion]).
text(book_discussion_opinion, s4, "Wat vind jij eigenlijk van het boek %first_name%?").
next(book_discussion_opinion, s4, "success", s5).
next(book_discussion_opinion, s4, "fail", s5f).

move(book_discussion_opinion, s5, say).
text(book_discussion_opinion, s5, "Bizar! Ik snap helemaal wat je bedoeld.").

move(book_discussion_opinion, s5f, say).
text(book_discussion_opinion, s5f, "Bizar!").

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

