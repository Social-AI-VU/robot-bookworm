%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Functional: tutorial			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(ex_tutorial, [type=functional, function=tutorial]).
move(ex_tutorial, s1, say).
text(ex_tutorial,  s1, "Ik zal eerst uitleggen hoe je met mij kunt praten.").
next(ex_tutorial,  s1, "true",  s2).

move(ex_tutorial, s2, say).
text(ex_tutorial,  s2, "Ik kan je alleen verstaan, nadat ik een vraag heb gesteld. \pau=400\ ").
next(ex_tutorial,  s2, "true",  s3).

move(ex_tutorial, s3, say).
text(ex_tutorial,  s3, "Als je antwoord geeft doe dat dan luid en duidelijk.").
next(ex_tutorial,  s3, "true",  s4).

move(ex_tutorial, s4, say).
text(ex_tutorial,  s4, "En wees niet te snel, anders mis ik het misschien. \pau=500\ ").
next(ex_tutorial,  s4, "true",  s5).

move(ex_tutorial, s5, say).
text(ex_tutorial,  s5, "Laten we dat een keer oefenen.").
next(ex_tutorial,  s5, "true",  s6).

move(ex_tutorial, s6, question).
moveConfig(ex_tutorial, s6, [type=quiz, context='color', inputModality=[speech=2], options=['groen'], correctAnswer=['groen']]).
leds(ex_tutorial, s6, direct, ["FaceLeds"], ["groen"]).
text(ex_tutorial, s6, "Welke kleuren zijn mijn ogen nu?").
next(ex_tutorial, s6, 'correct', s6cor).
next(ex_tutorial, s6, 'incorrect', s6incor).
next(ex_tutorial, s6, 'fail', s6f).

move(ex_tutorial, s6cor, say).
text(ex_tutorial,  s6cor, "Goed gezien en goed geantwoord.").
next(ex_tutorial,  s6cor, "true",  s7).

move(ex_tutorial, s6incor, say).
text(ex_tutorial,  s6incor, "Ik wou dat mijn ogen %ex_tutorial_s6% waren. Het belangrijkste is dat ik je goed kon verstaan.").
next(ex_tutorial,  s6incor, "true",  s7).

move(ex_tutorial, s6f, say).
text(ex_tutorial,  s6f, "Denk er aan niet te snel antwoord te geven. En lekker luid en duidelijk te praten.").
next(ex_tutorial,  s6f, "true",  s7).

move(ex_tutorial, s7, say).
text(ex_tutorial,  s7, "Mijn ogen worden nu altijd groen als ik luister.").
leds(ex_tutorial,  s7, reset).
next(ex_tutorial,  s7, "true",  s8).

move(ex_tutorial, s8, say).
text(ex_tutorial,  s8, "Zie je trouwens die twee donker grijze balkjes aan de voorkant van mijn voeten? Dat zijn mijn tenen.").
next(ex_tutorial,  s8, "true",  s9).

move(ex_tutorial, s9, say).
text(ex_tutorial,  s9, "En mijn grijze tenen zijn knopjes.").
next(ex_tutorial,  s9, "true",  s10).

move(ex_tutorial, s10, say).
moveConfig(ex_tutorial, s10, [eventListener=['links'='RightBumperPressed', 'rechts'='LeftBumperPressed']]).
text(ex_tutorial,  s10, "Toemaar, druk er maar eentje in.").
next(ex_tutorial,  s10, "links",  s11).
next(ex_tutorial,  s10, "rechts",  s11).

move(ex_tutorial, s11, say).
text(ex_tutorial,  s11, "Goed gedaan.").
next(ex_tutorial,  s11, "true",  s12).

move(ex_tutorial, s12, say).
text(ex_tutorial,  s12, "Ik denk dat we alles onder de knie hebben.").
next(ex_tutorial,  s12, "true",  s13).

move(ex_tutorial, s13, question).
moveConfig(ex_tutorial, s13, [type=yesno, context='answer_yesno']).
text(ex_tutorial, s13, "Heb je nog vragen?").
next(ex_tutorial, s13, 'answer_yes', s14y).
next(ex_tutorial, s13, 'answer_no', s15).
next(ex_tutorial, s13, 'answer_dontknow', s14y).
next(ex_tutorial, s13, 'fail', s14y).

move(ex_tutorial, s14y, say).
moveConfig(ex_tutorial, s14y, [eventListener=['true'='FrontTactilTouched']]).
text(ex_tutorial,  s14y, "%operator_name%, kun je even helpen?").
next(ex_tutorial,  s14y, "true",  s15).

move(ex_tutorial, s15, say).
text(ex_tutorial,  s15, "Top, laten we dan nog even kletsen.").
