%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Demo for the participant children: in scope of humorous behavior design co-creation sessions   %%%
%%%   The aim of this demo is 
%%%   1) give an intuition about the technical capabilities of NAO
%%%   2) explain the goal of the session 
%%%   NOTE: the lines with pause marker '\pau=' are skipped while executing the code using stub invoked by run-computer-robot.sh 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


minidialog(humor_creation_demo, [type=functional, function=creation]).

move(humor_creation_demo, s1, say).
text(humor_creation_demo,  s1, "Hallo lieve kinderen van groep %group_level%, en hallo Juf %teacher_name%.").
leds(humor_creation_demo,  s1, reset).
next(humor_creation_demo,  s1, "true",  s2).

move(humor_creation_demo, s2, say).
text(humor_creation_demo,  s2, "Mijn naam is %robot_name%. Ik ben een robot uit de NAO familie. Wat leuk om jullie te ontmoeten.").
next(humor_creation_demo,  s2, "true",  s3).

%Bow doesnt work 
% move(humor_creation_demo, s2a, say).
% anim(humor_demo_young,  s2a, file, 'resources/gestures/bow.json').
% leds(humor_creation_demo,  s2a, reset).
% next(humor_demo_young,  s2a, "true",  s3).

move(humor_creation_demo, s3, say).
anim(humor_creation_demo,  s3, file, 'resources/gestures/wave1.json').
leds(humor_creation_demo,  s3, reset).
next(humor_creation_demo,  s3, "true",  s4).

move(humor_creation_demo, s4, say).
text(humor_creation_demo,  s4, "Vinden jullie %robot_name% een leuke naam voor een robot zoals ik? \pau=900\ ").
anim(humor_creation_demo,  s4, file, 'resources/gestures/head_up.json').
next(humor_creation_demo,  s4, "true",  s5).

move(humor_creation_demo, s5, say).
text(humor_creation_demo, s5, "Gelukkig! \pau=300\ ").
next(humor_creation_demo, s5, "true",  s6).

move(humor_creation_demo, s6, say).
text(humor_creation_demo, s6, "Zal ik wat over mezelf vertellen? \pau=600\ ").
next(humor_creation_demo, s6, "true",  s7).

move(humor_creation_demo, s7, say).
text(humor_creation_demo,  s7, "Ik ben natuurlijk een robot, en daarom mag ik een kleine computer in mijn kop hebben.").
next(humor_creation_demo,  s7, "true",  s8).

move(humor_creation_demo, s8, say).
text(humor_creation_demo,  s8, "Daarom ben ik erg goed met cijfers en ik heb dit talent gebruikt om kinderen te helpen met rekenen.").
next(humor_creation_demo,  s8, "true",  s9).

move(humor_creation_demo, s9, say).
text(humor_creation_demo,  s9, "Maar nu ben ik diegene die wel wat hulp kan gebruiken.").
next(humor_creation_demo,  s9, "true",  s10).

move(humor_creation_demo, s10, say).
text(humor_creation_demo,  s10, "Ik doe mijn best, maar ik heb eigelijk jullie hulp hard nodig! Ik hoop dat jullie het leuk vinden om mij te helpen. \pau=200\ ").
next(humor_creation_demo,  s10, "true",  s11).

move(humor_creation_demo, s11, say).
text(humor_creation_demo,  s11, "Reken robot is niet het eerste wat ik heb geprobeerd te zijn.").
next(humor_creation_demo,  s11, "true",  s12).

move(humor_creation_demo, s12, say).
text(humor_creation_demo,  s12, "Ik heb ook een tijdje in het ziekenhuis, in de keuken, en met dieren gewerkt.").
next(humor_creation_demo,  s12, "true",  s13).

move(humor_creation_demo, s13, say).
text(humor_creation_demo,  s13, "Noem maar op.").
next(humor_creation_demo,  s13, "true",  s14).

move(humor_creation_demo, s14, say).
text(humor_creation_demo,  s14, "Zo ben ik aan het ontdekken wat ik later wil worden. Misschien een olifant?").
next(humor_creation_demo,  s14, "true",  s15).

move(humor_creation_demo, s15, say).
audio(humor_creation_demo,  s15, file, 'resources/sounds/elephant.wav').
anim(humor_creation_demo,  s15, file, 'resources/gestures/elephant.json').
%anim(humor_creation_demo,  s15, file, 'resources/gestures/head_up.json').
next(humor_creation_demo,  s15, "true",  s16).

move(humor_creation_demo, s16, say).
text(humor_creation_demo,  s16, "Ging het een beetje? \pau=200\ ").
next(humor_creation_demo,  s16, "true",  s17).

move(humor_creation_demo, s17, say).
text(humor_creation_demo,  s17, "Of liever een andere dier? ").
next(humor_creation_demo,  s17, "true",  s19).


move(humor_creation_demo, s19, say).
text(humor_creation_demo,  s19, "Of toch een Leeuw? Omdat ik zelf Leo heet. \pau=200\ ").
next(humor_creation_demo,  s19, "true",  s20).


move(humor_creation_demo, s20, say).
audio(humor_creation_demo,  s20, file, 'resources/sounds/lion1.wav').
anim(humor_creation_demo,  s20, file, 'resources/gestures/arms_in_air.json').
leds(humor_creation_demo,  s20, reset).
next(humor_creation_demo,  s20, "true",  s20a).

move(humor_creation_demo, s20a, say).
audio(humor_creation_demo,  s20a, file, 'resources/sounds/lion1.wav').
anim(humor_creation_demo,  s20a, file, 'resources/gestures/arms_in_air.json').
next(humor_creation_demo,  s20a, "true",  s21).

move(humor_creation_demo, s21, say).
text(humor_creation_demo,  s21, "Net als een echte Leeuw, toch? Een enge! \pau=600\ ").
leds(humor_creation_demo,  s21, reset).
next(humor_creation_demo,  s21, "true",  s22).

% sound(humor_creation_demo,  s12b, file, 'resources/sounds/epicsax.wav').

move(humor_creation_demo, s22, say).
text(humor_creation_demo,  s22, "Of misschien geen dier maar iets echt anders? \pau=200\ ").
next(humor_creation_demo,  s22, "true",  s23).


move(humor_creation_demo, s23, say).
text(humor_creation_demo,  s23, "Ik weet het! Een muzikant?").
next(humor_creation_demo,  s23, "true",  s23a).


%Misschien een miziekant?
move(humor_creation_demo, s23a, say).
audio(humor_creation_demo,  s23a, file, 'resources/sounds/epicsax.wav').
anim(humor_creation_demo,  s23a, file, 'resources/gestures/saxophone.json').
next(humor_creation_demo,  s23a, "true",  s26).

move(humor_creation_demo, s26, say).
text(humor_creation_demo,  s26, "Ben ik toch goed in? \pau=900\ ").
leds(humor_creation_demo,  s26, reset).
next(humor_creation_demo,  s26, "true",  s27).

move(humor_creation_demo, s27, say).
text(humor_creation_demo, s27, "Maar wat ik meer dan wat dan ook wil, is een grappig vriendje voor kinderen worden. Dat is mijn grootste droom. ").
leds(humor_creation_demo, s27, reset).
next(humor_creation_demo, s27, "true",  s28).

move(humor_creation_demo, s28, say).
text(humor_creation_demo,  s28, "Wat ik gezien heb is dat kinderen leuke grapjes maken, en heerlijk met elkaar lachen. Dat vind ik zo fijn. Maar ik ben er nog steeds niet zo goed in. \pau=200\ "). 
next(humor_creation_demo,  s28, "true",  s29).


move(humor_creation_demo, s29, say).
text(humor_creation_demo,  s29, "Ik kwam naar school met een mens, deze dame. Daar is ze. Ze heet %operator_name%.").
anim(humor_creation_demo,  s29, file, 'resources/gestures/point_larm_up.json').
next(humor_creation_demo,  s29, "true",  s29a).

move(humor_creation_demo, s29a, say).
text(humor_creation_demo,  s29a, "Ze is een beetje gek als ik dat mag zeggen. Omdat ze me in een kinderwagen heeft gebracht. Ze denkt dat ik een baby ben. Maar dat ben ik toch niet? \pau=400\ ").
next(humor_creation_demo,  s29a, "true",  s30).

move(humor_creation_demo, s30, say).
text(humor_creation_demo,  s30, "Ik hoop dat ik een goede grap heb gemaakt. Zie ik daar een paar lachende gezichten? \pau=400\ ").
next(humor_creation_demo,  s30, "true",  s31).


move(humor_creation_demo, s31, say).
text(humor_creation_demo, s31, "%operator_name%, vonden jullie het grappig? \pau=600\ ").
next(humor_creation_demo,  s31, "true",  s32).

move(humor_creation_demo, s32, say).
text(humor_creation_demo, s32, "Daar ben ik echt blij mee!").
next(humor_creation_demo,  s32, "true",  s33).


move(humor_creation_demo, s33, say).
text(humor_creation_demo, s33, "Kinderen, Ik wil vertellen waarom ik hier vandaag ben gekomen. Ik ben nog steeds een beetje onhandig en niet zo goed in vrienden maken. Ik heb jullie hulp hard nodig. 
Willen jullie aan mij laten zien wat kinderen leuk en grappig vinden? Dan kan ik van jullie leren hoe ik een leuke en vriendelijke robot kan worden.").
next(humor_creation_demo,  s33, "true",  s34).


%move(humor_creation_demo, s34, question).
%moveConfig(humor_creation_demo, s34, [type=openend, context='answer_open', inputModality=[speech=1]]).
%text(humor_creation_demo, s34, "Lijkt het jullie leuk om mij te helpen??").
%next(humor_creation_demo, s34, 'success', s35).
%next(humor_creation_demo, s34, 'fail', s35).

move(humor_creation_demo, s34, say).
text(humor_creation_demo, s34, "Lijkt het jullie leuk om mij te helpen? \pau=800\ ").
next(humor_creation_demo, s34, 'true', s35).

move(humor_creation_demo, s35, say).
text(humor_creation_demo, s35, "Ontzettend leuk!"). 
next(humor_creation_demo,  s35, "true",  s36).

move(humor_creation_demo, s36, say).
text(humor_creation_demo,  s36, "En mijn laatste verzoek aan jullie. 
Lena hier kan niet zo goed nederlands, maar ze doet haar best. Als je haar soms niet begrijpt, stel dan vragen. 
En help haar ook als je ziet dat ze het moeilijk heeft! Eens? \pau=600\ ").
next(humor_creation_demo,  s36, "true",  s37).

move(humor_creation_demo, s37, say).
text(humor_creation_demo,  s37, "Wat leuk! Dan ga ik jullie uitzwaaien. ").
next(humor_creation_demo,  s37, "true",  s38).

move(humor_creation_demo, s38, say).
text(humor_creation_demo,  s38, "Want nu ben ik al een beetje moe en ga lekker in mijn kinderwagen even uitrusten.").
next(humor_creation_demo,  s38, "true",  s39).

move(humor_creation_demo, s39, say).
text(humor_creation_demo,  s39, "Veel success met alle activiteiten vandaag. Dag!").
anim(humor_creation_demo,  s39, file, 'resources/gestures/wave1.json').



% Birthday greeting improvisation
%minidialog(humor_creation_demo, [type=functional, function=creation]).

%move(humor_creation_demo, s1, say).
%text(humor_creation_demo,  s1, "Hallo lieve groep 5! Hier ben ik weer.").
%leds(humor_creation_demo,  s1, reset).
%next(humor_creation_demo,  s1, "true",  s2).

%move(humor_creation_demo, s2, say).
%text(humor_creation_demo,  s2, "Ik hoor dat er iemand zijn verjaardag gaat vieren. Is dat zo?  \pau=600\ ").
%next(humor_creation_demo,  s2, "true",  s3).

%move(humor_creation_demo, s3, say).
%anim(humor_creation_demo,  s3, file, 'resources/gestures/wave1.json').
%leds(humor_creation_demo,  s3, reset).
%next(humor_creation_demo,  s3, "true",  s4).

%move(humor_creation_demo, s4, say).
%text(humor_creation_demo,  s4, "Ik weet wie het is! Het is Max, toch? \pau=600\ ").
%next(humor_creation_demo,  s4, "true",  s5).

%move(humor_creation_demo, s5, say).
%text(humor_creation_demo,  s5, "Max, van harte gefeliciteerd! Gaan jullie een verjaardag liedje voor Max zingen? Ik kan het nog zelf niet, maar ik wil graag naar jullie luisteren! \pau=600\ ").





