%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Demo for the youngest children: in scope of humorous behavior design co-creation sessions   %%%
%%%   Is useful to pilot the robot's introduction in front of a class, in this case - group 1/2
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


minidialog(humor_demo_young, [type=functional, function=creation]).

move(humor_demo_young, s1, say).
text(humor_demo_young,  s1, "Hallo lieve kinderen van groep %group_level% en juf %teacher_name%!").
leds(humor_demo_young,  s1, reset).
next(humor_demo_young,  s1, "true",  s1a).

move(humor_demo_young, s1a, say).
text(humor_demo_young,  s1a, "Mijn naam is %robot_name%. Ik ben een robot! Wat leuk om jullie te ontmoeten. \pau=300\ ").
%anim(humor_demo_young,  s1a, file, 'resources/gestures/bow.json').
%leds(humor_demo_young,  s1a, reset).
next(humor_demo_young,  s1a, "true",  s1b).

move(humor_demo_young, s1b, say).
anim(humor_demo_young,  s1b, file, 'resources/gestures/wave1.json').
leds(humor_demo_young,  s1b, reset).
next(humor_demo_young,  s1b, "true",  s2).

move(humor_demo_young, s2, say).
%moveConfig(humor_demo_young, s1a, [waitTimer=4000]).
text(humor_demo_young,  s2, "Vinden jullie %robot_name% een leuke naam voor een robot zoals ik? \pau=700\ ").
anim(humor_demo_young,  s2, file, 'resources/gestures/head_up.json').
leds(humor_demo_young,  s2, reset).
next(humor_demo_young,  s2, "true",  s3a).


move(humor_demo_young, s3a, say).
text(humor_demo_young, s3a, "Gelukkig! \pau=300\ ").
next(humor_demo_young, s3a, "true",  s4).


move(humor_demo_young, s4, say).
text(humor_demo_young, s4, "Zal ik wat over mezelf vertellen? \pau=600\ ").
next(humor_demo_young, s4, "true",  s5).

move(humor_demo_young, s5, say).
text(humor_demo_young,  s5, "Ik ben natuurlijk een robot en er zit een kleine computer in mijn kop.").
% text(humor_demo_young,  s5, "Wat leuk om je te ontmoeten, %first_name%.").
% text(humor_demo_young,  s5, "Wat leuk om jullie te ontmoeten, Theo en Ellie.").
next(humor_demo_young,  s5, "true",  s6).

move(humor_demo_young, s6, say).
text(humor_demo_young,  s6, "Daarom ben ik erg goed met cijfers en ik heb dit talent gebruikt om kinderen te helpen met rekenen.").
next(humor_demo_young,  s6, "true",  s7).

move(humor_demo_young, s7, say).
text(humor_demo_young,  s7, "Maar nu ben ik degene die wel wat hulp kan gebruiken.").
next(humor_demo_young,  s7, "true",  s8).

move(humor_demo_young, s8, say).
text(humor_demo_young,  s8, "Ik doe mijn best maar ik heb eigelijk jullie hulp hard nodig. Ik hoop dat jullie het leuk vinden om mij te helpen.").
next(humor_demo_young,  s8, "true",  s9).


move(humor_demo_young, s9, say).
text(humor_demo_young,  s9, "Reken robot  is niet het eerste wat ik heb geprobeerd te zijn.").
next(humor_demo_young,  s9, "true",  s10).

move(humor_demo_young, s10, say).
text(humor_demo_young,  s10, "Ik heb ook een tijdje in het ziekenhuis, in de keuken, en met dieren gewerkt.").
next(humor_demo_young,  s10, "true",  s11).

move(humor_demo_young, s11, say).
text(humor_demo_young,  s11, "Noem maar op.").
next(humor_demo_young,  s11, "true",  s12).

move(humor_demo_young, s12, say).
text(humor_demo_young,  s12, "Zo ben ik aan het ontdekken wat ik later wil worden. Misschien een olifant?").
next(humor_demo_young,  s12, "true",  s12c).


%Misschien een olifant?
%move(ex_greeting_2, s2, say).
%audio(ex_greeting_2, s2, id, handshake_sound).
%anim(ex_greeting_2, s2, id, handshake_motion).

move(humor_demo_young, s12c, say).
anim(humor_demo_young,  s12c, file, 'resources/gestures/head_up.json').
audio(humor_demo_young,  s12c, file, 'resources/sounds/elephant.wav').
leds(humor_demo_young,  s12c, reset).
next(humor_demo_young,  s12c, "true",  s12ca).

move(humor_demo_young, s12ca, say).
text(humor_demo_young,  s12ca, "Ging het een beetje? \pau=200\ ").
next(humor_demo_young,  s12ca, "true",  s12cb).

move(humor_demo_young, s12cb, say).
text(humor_demo_young,  s12cb, "Of misschien een andere dier? ").
next(humor_demo_young,  s12cb, "true",  s12c1).

%move(robospelen_2_ingeschreven, s25, say).
%text(robospelen_2_ingeschreven, s25, "Nu is het echt!").
%anim(robospelen_2_ingeschreven, s25, file, "resources/gestures/arms_in_air.json").
%leds(robospelen_2_ingeschreven, s25, reset).
%next(robospelen_2_ingeschreven, s25, "true", s26).

move(humor_demo_young, s12c1, say).
text(humor_demo_young,  s12c1, "Of toch een Leeuw? Want ik zelf Leo heet. \pau=200\ ").
audio(humor_demo_young,  s12c1, file, 'resources/sounds/lion1.wav').
anim(humor_demo_young,  s12c1, file, 'resources/gestures/arms_in_air.json').
leds(humor_demo_young,  s12c1, reset).
next(humor_demo_young,  s12c1, "true",  s12c1x).

move(humor_demo_young, s12c1x, say).
audio(humor_demo_young,  s12c1x, file, 'resources/sounds/lion1.wav').
anim(humor_demo_young,  s12c1x, file, 'resources/gestures/arms_in_air.json').
leds(humor_demo_young,  s12c1x, reset).
next(humor_demo_young,  s12c1x, "true",  s12c2).

move(humor_demo_young, s12c2, say).
text(humor_demo_young,  s12c2, "Net als een echte Leeuw ben ik, toch? Een enge! \pau=600\ ").
leds(humor_demo_young,  s12c2, reset).
next(humor_demo_young,  s12c2, "true",  s12cr).

% sound(humor_demo_young,  s12b, file, 'resources/sounds/epicsax.wav').

move(humor_demo_young, s12cr, say).
text(humor_demo_young,  s12cr, "Of misschien geen dier maar iets echt anders? \pau=200\ ").
next(humor_demo_young,  s12cr, "true",  s12d).

%Misschien een miziekant?
move(humor_demo_young, s12d, say).
text(humor_demo_young,  s12d, "Ik weet het! Een muzikant?").
audio(humor_demo_young,  s12d, file, 'resources/sounds/epicsax.wav').
anim(humor_demo_young,  s12d, file, 'resources/gestures/saxophone.json').
next(humor_demo_young,  s12d, "true",  s12e).

move(humor_demo_young, s12e, say).
text(humor_demo_young,  s12e, "Of misschien een danser? Zal ik aan jullie laten zien hoe ik dans? Kijk eens. \pau=400\ ").
anim(humor_demo_young,  s12e, file, 'resources/gestures/dance_move_slow.json').
audio(humor_demo_young,  s12e, file, 'resources/sounds/disco.wav').
next(humor_demo_young,  s12e, "true",  s12f).

move(humor_demo_young, s12f, say).
anim(humor_demo_young,  s12f, file, 'resources/gestures/dance_move_fastest.json').
next(humor_demo_young,  s12f, "true",  s12g).

move(humor_demo_young, s12g, say).
text(humor_demo_young,  s12g, "Ben ik goed in dansen? \pau=600\ ").
leds(humor_demo_young,  s12g, reset).
next(humor_demo_young,  s12g, "true",  s12h).

move(humor_demo_young, s12h, say).
text(humor_demo_young, s12h, "Maar vooral, Ik zou graag een grappig vriendje voor kinderen willen worden. Dat is mijn grootsee droom").
leds(humor_demo_young, s12h, reset).
next(humor_demo_young, s12h, "true",  s13).

move(humor_demo_young, s13, say).
text(humor_demo_young,  s13, "Wat ik gezien heb is dat kinderen leuke grapjes maken en heerlijk met elkaar lachen. Dat vind ik zo fijn."). 
next(humor_demo_young,  s13, "true",  s14).

move(humor_demo_young, s14, say).
text(humor_demo_young,  s14, "Ik kwam met een mens, deze dame. Daar staat ze.. Ze heet %operator_name%. %operator_name% is een beetje gek als ik dat mag zeggen..  Omdat ze me in een kinderwagen heeft gebracht. Ze denkt dat ik een baby ben. Maar dat ben ik toch niet? \pau=400\ ").
anim(humor_demo_young,  s14, file, 'resources/gestures/point_larm_up.json').
next(humor_demo_young,  s14, "true",  s15).

move(humor_demo_young, s15, say).
text(humor_demo_young,  s15, "Ik hoop dat ik een goede grap heb gemaakt. Zie ik een paar lachende gezichten al? \pau=400\ ").
next(humor_demo_young,  s15, "true",  s15a).

move(humor_demo_young, s15a, say).
text(humor_demo_young,  s15a, "Ik heb hier zoveel plezier gehad met jullie, kinderen. Mag ik nog een keertje bij jullie langskomen? \pau=600\ ").
next(humor_demo_young,  s15a, "true",  s16).

move(humor_demo_young, s16, say).
text(humor_demo_young,  s16, "Wat leuk! Dan ga ik jullie uitzwaaien. ").
next(humor_demo_young,  s16, "true",  s17).

move(humor_demo_young, s17, say).
text(humor_demo_young,  s17, "Want nu ben ik al een beetje moe en ga lekker in mijn kinderwagen even uitrusten. Dag!").
anim(humor_demo_young,  s17, file, 'resources/gestures/wave1.json').


