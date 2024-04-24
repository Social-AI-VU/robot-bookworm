%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	   Session 1: Shared general minidialogs           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Greeting			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(first_intro, [type=functional, function=greeting]).
move(first_intro, s1, say).
text(first_intro, s1, "Hoi! Wat leuk dat je er bent!").
anim(first_intro, s1, file, "resources/gestures/wave1.json").
next(first_intro, s1, "true", s2).

move(first_intro, s2, say).
text(first_intro, s2, "Volgens mij hebben wij elkaar al eens eerder gezien in de klas.").
next(first_intro, s2, "true", s3).

move(first_intro, s3, say).
text(first_intro, s3, "Maar leuk om je nu echt te kunnen spreken.").
next(first_intro, s3, "true", s4).

move(first_intro, s4, say).
text(first_intro, s4, "Zoals je weet heet ik %robot_name%.").
next(first_intro, s4, "true", s5).

move(first_intro, s5, say).
moveConfig(first_intro, s5, [waitTimer=5000]).
text(first_intro, s5, "Hoe heet jij?").
next(first_intro, s5, "true", s6).

move(first_intro, s6, say).
text(first_intro, s6, "Aangenaam %first_name%!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Tutorial			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(tutorial, [type=functional, function=tutorial]).
move(tutorial, s1, say).
text(tutorial,  s1, "Ik zal eerst uitleggen hoe je met mij kunt praten.").
next(tutorial,  s1, "true",  s2).

move(tutorial, s2, say).
text(tutorial,  s2, "Ik kan je alleen verstaan, nadat ik een vraag heb gesteld. \pau=400\ ").
next(tutorial,  s2, "true",  s3).

move(tutorial, s3, say).
text(tutorial,  s3, "Als je antwoord geeft doe dat dan luid en duidelijk.").
next(tutorial,  s3, "true",  s4).

move(tutorial, s4, say).
text(tutorial,  s4, "En wees niet te snel, anders mis ik het misschien. \pau=500\ ").
next(tutorial,  s4, "true",  s5).

move(tutorial, s5, say).
text(tutorial,  s5, "Laten we dat een keer oefenen.").
next(tutorial,  s5, "true",  s6).

move(tutorial, s6, question).
moveConfig(tutorial, s6, [type=quiz, context='color', inputModality=[speech=2], options=['groen'], correctAnswer=['groen']]).
leds(tutorial, s6, direct, ["FaceLeds"], ["groen"]).
text(tutorial, s6, "Welke kleuren zijn mijn ogen nu?").
next(tutorial, s6, 'correct', s6cor).
next(tutorial, s6, 'incorrect', s6incor).
next(tutorial, s6, 'fail', s6f).

move(tutorial, s6cor, say).
text(tutorial,  s6cor, "Goed gezien en goed geantwoord.").
next(tutorial,  s6cor, "true",  s7).

move(tutorial, s6incor, say).
text(tutorial,  s6incor, "Ik wou dat mijn ogen %tutorial_s6% waren. Het belangrijkste is dat ik je goed kon verstaan.").
next(tutorial,  s6incor, "true",  s7).

move(tutorial, s6f, say).
text(tutorial,  s6f, "Denk er aan niet te snel antwoord te geven. En lekker luid en duidelijk te praten.").
next(tutorial,  s6f, "true",  s7).

move(tutorial, s7, say).
text(tutorial,  s7, "Mijn ogen worden nu altijd groen als ik luister.").
leds(tutorial,  s7, reset).
next(tutorial,  s7, "true",  s8).

move(tutorial, s8, say).
text(tutorial,  s8, "Zie je trouwens die twee donker grijze balkjes aan de voorkant van mijn voeten? Dat zijn mijn tenen.").
next(tutorial,  s8, "true",  s9).

move(tutorial, s9, say).
text(tutorial,  s9, "En mijn grijze tenen zijn knopjes.").
next(tutorial,  s9, "true",  s10).

move(tutorial, s10, say).
moveConfig(tutorial, s10, [eventListener=['links'='RightBumperPressed', 'rechts'='LeftBumperPressed']]).
text(tutorial,  s10, "Toemaar, druk er maar eentje in.").
next(tutorial,  s10, "links",  s11).
next(tutorial,  s10, "rechts",  s11).

move(tutorial, s11, say).
text(tutorial,  s11, "Goed gedaan.").
next(tutorial,  s11, "true",  s12).

move(tutorial, s12, say).
text(tutorial,  s12, "Ik denk dat we alles onder de knie hebben.").
next(tutorial,  s12, "true",  s13).

move(tutorial, s13, question).
moveConfig(tutorial, s13, [type=yesno, context='answer_yesno']).
text(tutorial, s13, "Heb je nog vragen?").
next(tutorial, s13, 'answer_yes', s14y).
next(tutorial, s13, 'answer_no', s15).
next(tutorial, s13, 'answer_dontknow', s14y).
next(tutorial, s13, 'fail', s14y).

move(tutorial, s14y, say).
moveConfig(tutorial, s14y, [eventListener=['true'='FrontTactilTouched']]).
text(tutorial,  s14y, "%operator_name%, kun je even helpen?").
next(tutorial,  s14y, "true",  s15).

move(tutorial, s15, say).
text(tutorial,  s15, "Top, laten we verder gaan").
 