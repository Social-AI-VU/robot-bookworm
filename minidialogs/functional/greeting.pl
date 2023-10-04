%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		    Functional: greetings and goodbyes	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% First greeting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(ex_greeting_1, [type=functional, function=greeting]).
move(ex_greeting_1, s1, say).
text(ex_greeting_1,  s1, "Hallo ik ben %robot_name%").
next(ex_greeting_1,  s1, "true",  s2).

move(ex_greeting_1, s2, say).
text(ex_greeting_1,  s2, "En ik ben een reken robot.").
next(ex_greeting_1,  s2, "true",  s3).

move(ex_greeting_1, s3, say).
text(ex_greeting_1,  s3, "Of eigenlijk, dat probeer ik te zijn.").
next(ex_greeting_1,  s3, "true",  s4).

move(ex_greeting_1, s4, say).
moveConfig(ex_greeting_1, s4, [waitTimer=4000]).
text(ex_greeting_1, s4, "Hoe heet jij?").
next(ex_greeting_1, s4, "true", s5).

move(ex_greeting_1, s5, say).
text(ex_greeting_1,  s5, "Wat leuk om je te ontmoeten, %first_name%.").
next(ex_greeting_1,  s5, "true",  s6).

move(ex_greeting_1, s6, say).
text(ex_greeting_1,  s6, "Ik ben aan het leren om kinderen te helpen met rekenen.").
next(ex_greeting_1,  s6, "true",  s7).

move(ex_greeting_1, s7, say).
text(ex_greeting_1,  s7, "Maar nu ben ik diegene die wel wat hulp kan gebruiken.").
next(ex_greeting_1,  s7, "true",  s8).

move(ex_greeting_1, s8, say).
text(ex_greeting_1,  s8, "Wat fijn dat je mij daar bij wilt helpen.").
next(ex_greeting_1,  s8, "true",  s9).

move(ex_greeting_1, s9, say).
text(ex_greeting_1,  s9, "Reken robot zijn is niet het eerste wat ik heb geprobeerd.").
next(ex_greeting_1,  s9, "true",  s10).

move(ex_greeting_1, s10, say).
text(ex_greeting_1,  s10, "Ik heb ook een tijdje in het ziekenhuis gewerkt, en in de keuken, en met dieren.").
next(ex_greeting_1,  s10, "true",  s11).

move(ex_greeting_1, s11, say).
text(ex_greeting_1,  s11, "Noem maar op.").
next(ex_greeting_1,  s11, "true",  s12).

move(ex_greeting_1, s12, say).
text(ex_greeting_1,  s12, "Zo ben ik aan het ontdekken wat ik later wil worden.").
next(ex_greeting_1,  s12, "true",  s13).

move(ex_greeting_1, s13, say).
text(ex_greeting_1,  s13, "Op al die plekken heb ik ook veel robot vrienden gemaakt.").
next(ex_greeting_1,  s13, "true",  s14).

move(ex_greeting_1, s14, say).
text(ex_greeting_1,  s14, "Daar vertel ik straks vast meer over.").


% Second greeting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(ex_greeting_2, [type=functional, function=greeting]).
move(ex_greeting_2, s1, say).
text(ex_greeting_2,  s1, "Hoi %first_name%, leuk je weer te zien.").
next(ex_greeting_2,  s1, "true",  s2).

move(ex_greeting_2, s2, say).
audio(ex_greeting_2, s2, id, handshake_sound).
anim(ex_greeting_2, s2, id, handshake_motion).

% Goodbye
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(ex_goodbye_1, [type=functional, function=goodbye]).
move(ex_goodbye_1, s1, say).
text(ex_goodbye_1, s1, "Zo %first_name%, we zijn nu bij het einde gekomen.").
next(ex_goodbye_1, s1, "true",  s2).

move(ex_goodbye_1, s2, question).
moveConfig(ex_goodbye_1, s2, [type=yesno, context='answer_yesno']).
text(ex_goodbye_1, s2, "Jamme hè").
next(ex_goodbye_1, s2, "answer_yes", s3ja).
next(ex_goodbye_1, s2, "answer_no", s3nee).
next(ex_goodbye_1, s2, "answer_dontknow", s4).
next(ex_goodbye_1, s2, "fail", s4).

move(ex_goodbye_1, s3ja, say).
text(ex_goodbye_1, s3ja, "Vind ik ook.").
next(ex_goodbye_1, s3ja, "true",  s4).

move(ex_goodbye_1, s3nee, question).
moveConfig(ex_goodbye_1, s3nee, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(ex_goodbye_1, s3nee, "Wat vond je er niet leuk aan?").
next(ex_goodbye_1, s3nee, "success", s4).
next(ex_goodbye_1, s3nee, "fail", s4).

move(ex_goodbye_1, s4, question).
moveConfig(ex_goodbye_1, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(ex_goodbye_1, s4, "Wat vond je het leukste?").
next(ex_goodbye_1, s4, "success", s5).
next(ex_goodbye_1, s4, "fail", s5).

move(ex_goodbye_1, s5, say).
text(ex_goodbye_1, s5, "Ja toch! Ik vond het leukste dat jij zo jou best deed.").
next(ex_goodbye_1, s5, "true",  s6).

move(ex_goodbye_1, s6, say).
text(ex_goodbye_1, s6, "Dat was echt te merken. Dankjewel daarvoor.").
next(ex_goodbye_1, s6, "true",  s7).

move(ex_goodbye_1, s7, say).
text(ex_goodbye_1, s7, "Dan wens ik je graag veel success verder op school.").
next(ex_goodbye_1, s7, "true",  s8).

move(ex_goodbye_1, s8, say).
text(ex_goodbye_1, s8, "En een fijne dag.").
next(ex_goodbye_1, s8, "true",  s9).

move(ex_goodbye_1, s9, say).
text(ex_goodbye_1, s9, "Doei, %first_name%!").
next(ex_goodbye_1, s9, "true",  s10).

move(ex_goodbye_1, s10, say).
audio(ex_goodbye_1, s10, id, handshake_sound).
anim(ex_goodbye_1, s10, id, handshake_motion).