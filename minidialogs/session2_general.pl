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
%%% 	          	Interest: Family		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(interest_family, s1, say).
text(interest_family,  s1, "Je zult dit vast herkennen.").
next(interest_family,  s1, "true",  s2).

move(interest_family, s2, say).
text(interest_family,  s2, "Soms heb je van die dagen dat je niet zo tevreden bent over jezelf.").
next(interest_family,  s2, "true",  s3).

move(interest_family, s3, say).
text(interest_family,  s3, "Ik zou zelf wel wat meer kleur willen hebben.").
next(interest_family,  s3, "true",  s4).

move(interest_family, s4, say).
text(interest_family,  s4, "Ik heb broertjes en zusjes en die zijn rood, en blauw, en zelfs oranje.").
next(interest_family,  s4, "true",  s5).

move(interest_family, s5, say).
text(interest_family,  s5, "Ik denk dat ik een beetje jaloers ben.").
next(interest_family,  s5, "true",  s6).

move(interest_family, s6, question).
moveConfig(interest_family, s6, [type=yesno, context='answer_yesno', umVariable=interest_family_has_siblings]).
text(interest_family, s6, "Heb jij broers of zussen?").
next(interest_family, s6, 'answer_yes', s7y).
next(interest_family, s6, 'answer_no', s7n).
next(interest_family, s6, 'answer_dontknow', s7dn).
next(interest_family, s6, 'fail', s7dn).

move(interest_family, s7y, say).
text(interest_family,  s7y, "Leuk zeg. Ondanks dat ik soms een beetje jaloers ben, houd ik wel heel veel van mijn broertjes en zusjes.").
next(interest_family,  s7y, "true",  s8).

move(interest_family, s7n, say).
text(interest_family,  s7n, "Je mag er wel eetje van mij leenen hoor.").
next(interest_family,  s7n, "true",  s8).

move(interest_family, s7dn, say).
text(interest_family,  s7dn, "Bizar!").
next(interest_family,  s7dn, "true",  s8).

move(interest_family, s8, question).
moveConfig(interest_family, s8, [type=yesno, context='answer_yesno']).
text(interest_family, s8, "Heb je een leuk verhaal over je familie die je wilt vertellen?").
next(interest_family, s8, 'answer_yes', s9y).
next(interest_family, s8, 'answer_no', s9n).
next(interest_family, s8, 'answer_dontknow', s9n).
next(interest_family, s8, 'fail', s9n).

move(interest_family, s9y, question).
moveConfig(interest_family, s9y, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=interest_family_story]).
text(interest_family, s9y, "Ik ben benieuwd, vertel maar.").
next(interest_family, s9y, 'success', s10y).
next(interest_family, s9y, 'fail', s11).

move(interest_family, s10y, say).
moveConfig(interest_family, s10y, [noAnimation="true"]).
text(interest_family,  s10y, "Wat leuk om te horen zeg. Laat ik ook een verhaal delen.").
next(interest_family,  s10y, "true",  s11).

move(interest_family, s9n, say).
moveConfig(interest_family, s9n, [noAnimation="true"]).
text(interest_family,  s9n, "Helemaal prima. Ik heb nog wel een grappig verhaal.").
next(interest_family,  s9n, "true",  s11).

move(interest_family, s11, say).
moveConfig(interest_family, s11, [noAnimation="true"]).
text(interest_family,  s11, "Ik heb met mijn familie eens mee gedaan aan een robot voetbal toernooi.").
next(interest_family,  s11, "true",  s12).

move(interest_family, s12, say).
moveConfig(interest_family, s12, [noAnimation="true"]).
text(interest_family,  s12, "Het was echt een zootje ongeregeld, met veel vallen en opstaan.").
next(interest_family,  s12, "true",  s13).

move(interest_family, s13, say).
moveConfig(interest_family, s12, [noAnimation="true"]).
text(interest_family,  s13, "Kijk maar eens op juw Tube, je kunt zoeken op WK robot voetbal.").
next(interest_family,  s13, "true",  s14).

move(interest_family, s14, say).
moveConfig(interest_family, s14, [noAnimation="true"]).
text(interest_family,  s14, "Dan valt er heel wat te lachen. We hadden zelf ook de grootste lol.").


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Goodbye				   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(goodbye_2, [type=book, function=goodbye]).

move(goodbye_2, s1, say).
text(goodbye_2, s1, "Dat was het nu echt.").
next(goodbye_2, s1, "true", s2).

move(goodbye_2, s2, say).
text(goodbye_2, s2, "Je mag dit boek en je speciale leescompas mee naar huis nemen en lekker verder lezen!").
next(goodbye_2, s2, "true", s3).

move(goodbye_2, s3, say).
text(goodbye_2, s3, "Ik wens je veel leesplezier en een leuke dag verder.").
next(goodbye_2, s3, "true", s4).

move(goodbye_2, s4, say).
text(goodbye_2, s4, "Tot de volgende keer %first_name%!").
next(goodbye_2, s4, "true", s5).

move(goodbye_2, s5, say).
audio(goodbye_2, s5, id, handshake_sound).
anim(goodbye_2, s5, id, handshake_motion).