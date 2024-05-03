%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	   Session 2: Shared general minidialogs           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Greeting			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(greeing_2, [type=functional, function=greeting]).
move(greeting_2, s1, say).
text(greeting_2, s1, "Hallo %first_name% !").
next(greeting_2, s1, "true", s2).

move(greeting_2, s2, say).
audio(greeting_2, s2, id, handshake_sound).
anim(greeting_2, s2, id, handshake_motion).
next(greeting_2, s2, "true", s3).

move(greeting_2, s3, say).
text(greeting_2, s3, "Leuk je weer te zien!").
next(greeting_2, s3, "true", s4).

move(greeting_2, s4, question).
moveConfig(greeting_2, s4, [type=yesno, context='answer_yesno']).
text(greeting_2, s4, "Heb je een leuke dag vandaag?").
next(greeting_2, s4, "answer_yes", s5ja).
next(greeting_2, s4, "answer_no", s5nee).
next(greeting_2, s4, "answer_dontknow", s5nee).
next(greeting_2, s4, "fail", s5nee).

move(greeting_2, s5ja, say).
text(greeting_2, s5ja, "Gelukkig!").

move(greeting_2, s5nee, say).
text(greeting_2, s5nee, "Oh, dat is jammer!").
next(greeting_2, s5nee, "true", s6nee).

move(greeting_2, s6nee, say).
text(greeting_2, s6nee, "Laten we het dan snel over iets leuks hebben.").


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Goodbye				   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(goodbye_2, [type=book, function=goodbye]).

move(goodbye_2, s1, say).
text(goodbye_2, s1, "Onze tijd is bijna op. Je mag dit boek en je speciale boekenlegger mee naar huis nemen en lekker verder lezen!").
next(goodbye_2, s1, "true", s2).

move(goodbye_2, s2, say).
text(goodbye_2, s2, "Volgende week zien we elkaar weer, en ik ben heel benieuwd wat je van het boek vindt!").
next(goodbye_2, s2, "true", s3).

move(goodbye_2, s3, say).
text(goodbye_2, s3, "Ik hoop dat je het met veel plezier zult lezen, zodat we er samen leuk over kunnen praten.").
next(goodbye_2, s3, "true", s4).

move(goodbye_2, s4, say).
text(goodbye_2, s4, "Ik wens je veel leesplezier en een leuke dag verder. Tot de volgende keer!"). 