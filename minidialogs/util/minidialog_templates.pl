%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		  Generated Dialog Placeholders		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


minidialog(placeholder_1, [type=placeholder]).

move(placeholder_1, s1, say).
placeholder_text(placeholder_1, s1, observation).
next(placeholder_1, s1, "true", s2).

move(placeholder_1, s2, question).
moveConfig(placeholder_1, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
placeholder_text(placeholder_1, s2, open_question).
next(placeholder_1, s2, 'success', s3).
next(placeholder_1, s2, 'fail', s3).

move(placeholder_1, s3, say).
placeholder_text(placeholder_1, s3, response).