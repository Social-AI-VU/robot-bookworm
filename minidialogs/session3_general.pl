%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	   Session 3: Shared general minidialogs           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Greeting			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(greeting_3, [type=functional, function=greeting]).
move(greeting_3, s1, say).
text(greeting_3, s1, "Hallo %first_name% !").
next(greeting_3, s1, "true", s2).

move(greeting_3, s2, say).
audio(greeting_3, s2, id, handshake_sound).
anim(greeting_3, s2, id, handshake_motion).
next(greeting_3, s2, "true", s3).

move(greeting_3, s3, say).
text(greeting_3, s3, "Leuk je weer te zien!").
next(greeting_3, s3, "true", s4).

move(greeting_3, s4, say).
text(greeting_3, s4, "We hebben veel te bespreken, laten we snel beginnen.").
 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Greeting			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(goodbye_3, [type=functional, function=greeting]).
move(goodbye_3, s1, say).
text(goodbye_3, s1, "Zo dat was het weer voor vandaag %first_name%!").
next(goodbye_3, s1, "true", s2).

move(goodbye_3, s2, say).
text(goodbye_3, s2, "De volgende keer is alweer de laatste keer.").
next(goodbye_3, s2, "true", s3).

move(goodbye_3, s3, say).
text(goodbye_3, s3, "Vergeet dan niet je boek weer in te leveren.").
next(goodbye_3, s3, "true", s4).

move(goodbye_3, s4, say).
text(goodbye_3, s4, "Maar vor nu, lees lekker door.").
next(goodbye_3, s4, "true", s5).

move(goodbye_3, s5, say).
text(goodbye_3, s5, "en gebruik mijn leestip.").
next(goodbye_3, s5, "true", s6).

move(goodbye_3, s6, say).
text(goodbye_3, s6, "Tot de volgende keer! Doei doei.").
next(goodbye_3, s6, "true", s7).

move(goodbye_3, s7, say).
audio(goodbye_3, s7, id, handshake_sound).
anim(goodbye_3, s7, id, handshake_motion).
