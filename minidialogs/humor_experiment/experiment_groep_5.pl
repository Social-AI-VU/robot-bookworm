%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% experiment groep 5                                     %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Robot's Introduction %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group_5_intro, [type=humor_experiment, function=introduction]).
move(group_5_intro, s1, say).
text(group_5_intro, s1, "Hoi! Ik ben Leo en hier ben ik weer.").
next(group_5_intro,  s1, "true",  s2).

move(group_5_intro, s2, say).
anim(group_5_intro,  s2, file, 'resources/gestures/wave1.json').
leds(group_5_intro,  s2, reset).
next(group_5_intro,  s2, "true",  s3).

move(group_5_intro, s3, question).
moveConfig(group_5_intro, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_intro, s3, "Weet je nog dat ik een tijdje geleden bij jou in de klas was, en vroeg om me te helpen om goede grappen te leren maken?").
next(group_5_intro, s3, "success", s4).
next(group_5_intro, s3, "fail", s4).

move(group_5_intro, s4, say).
text(group_5_intro, s4, "Als ik het goed heb, We hebben samen plezier gehad en ideeën uitgewisseld!").
next(group_5_intro, s4, "true", s5).

move(group_5_intro, s5, say).
text(group_5_intro, s5, "Ook al hebben we niet persoonlijk gepraat tijdens de creatieve ochtend, wilde ik toch even zeggen dat ik dankbaar ben dat je erbij was.").
next(group_5_intro, s5, "true", s6).

move(group_5_intro, s6, say).
text(group_5_intro, s6, "En nu ben ik zo blij dat ik een-op-een met jou kan kletsen!").
next(group_5_intro, s6, "true", s7).

move(group_5_intro, s7, question).
moveConfig(group_5_intro, s7, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_intro, s7, "Hoe heet jij eigenlijk ?").
next(group_5_intro, s7, "success", s8).
next(group_5_intro, s7, "fail", s8).

move(group_5_intro, s8, say).
text(group_5_intro, s8, "Aangenaam!").
next(group_5_intro, s8, "true", s9).

move(group_5_intro, s9, question).
moveConfig(group_5_intro, s9, [type=openend, context='answer_open']).
text(group_5_intro, s9, "Ik maak graag een paar grapjes voor je. Ben je klaar voor?").
next(group_5_intro, s9, "success", s9y).
next(group_5_intro, s9, "fail", s9y).

move(group_5_intro, s9y, say).
text(group_5_intro, s9y, "Geweldig! Laten we beginnen.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%           Joke 1 - Robot Imitation
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%Robot: "Ik heb iets grappigs ontdekt! Ik kan een andere robot perfect nadoen. "Kijk maar!"
%Robot begint te bewegen en geluiden te maken die lijken op die van een andere robot
%Kind: ..

%Robot: "Tsja..l! Ik heb er veel tijd aan besteed om mijn robot-imitatie te perfectioneren. 
% Maar weet je wat het grappige is? Ik denk dat ik soms beter ben dan de echte robots!"

%"Ja, ik kan alle bewegingen en geluiden precies imiteren. Ik ben een meester in robot-na-apen! 
% Misschien moet ik een eigen robotshow beginnen."


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%           Joke 1.1 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group_5_joke_1_1, [type=humor_experiment, function=joke]).
move(group_5_joke_1_1, s1, question).
moveConfig(group_5_joke_1_1, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_1_1, s1, "Ik heb iets grappigs ontdekt! Ik kan een andere robot perfect nadoen. Mag ik het aan je laten zien?").
next(group_5_joke_1_1, s1, "success", s2).
next(group_5_joke_1_1, s1, "fail", s2).

move(group_5_joke_1_1, s2, say).
text(group_5_joke_1_1, s2, "Hier komt-ie!").
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%           Joke 1.2
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group_5_joke_1_2, [type=humor_experiment, function=joke]).
move(group_5_joke_1_2, s1, say).
% https://www.youtube.com/watch?v=Hi7EgK3nk90&ab_channel=MuziekInSchool
%TODO: robot_1
audio(group_5_joke_1_2, s1, file, 'resources/sounds/robot_1.wav').
anim(group_5_joke_1_2, s1, file, 'resources/gestures/ik_ben_een_robot.json').
next(group_5_joke_1_2, s1, "true", s2).

move(group_5_joke_1_2, s2, question).
moveConfig(group_5_joke_1_2, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_1_2, s2, "Lukt het mij een beetje?").
next(group_5_joke_1_2, s2, "success", s2a).
next(group_5_joke_1_2, s2, "fail", s2a).

move(group_5_joke_1_2, s2a, say).
text(group_5_joke_1_2, s2a, "Prima! Dan ga ik lekker door!").
next(group_5_joke_1_2, s2a, "true", s3).

move(group_5_joke_1_2, s3, say).
audio(group_5_joke_1_2, s3, file, 'resources/sounds/robot_2.wav').
anim(group_5_joke_1_2, s3, file, 'resources/gestures/ik_ben_een_robot.json').
next(group_5_joke_1_2, s3, "true", s3a).

move(group_5_joke_1_2, s3a, question).
moveConfig(group_5_joke_1_2, s3a, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_1_2, s3a, "Tsja..! Ik heb er veel tijd aan besteed om mijn robot-imitatie te perfectioneren. Maar weet je wat het grappige is?").
next(group_5_joke_1_2, s3a, "success", s4).
next(group_5_joke_1_2, s3a, "fail", s4).

move(group_5_joke_1_2, s4, say).
text(group_5_joke_1_2, s4, "Ik denk dat ik soms beter ben dan de echte robots!").
next(group_5_joke_1_2, s4, "true", s5).

move(group_5_joke_1_2, s5, say).
text(group_5_joke_1_2, s5, "Ja, ik kan alle bewegingen en geluiden precies imiteren. Ik ben een echte talent in robot-na-apen! Misschien moet ik een eigen robotshow beginnen.").
next(group_5_joke_1_2, s5, "true", s5a).

move(group_5_joke_1_2, s5a, say).
text(group_5_joke_1_2, s5a, "En voor de robotshow is het leuk als ik ook een een dansje doe. Je mag natuurlijk ook meedoen hoor!").
next(group_5_joke_1_2, s5a, "true", s6).

move(group_5_joke_1_2, s6, say).
audio(group_5_joke_1_2, s6, file, 'resources/sounds/I_am_a_robot.wav').
anim(group_5_joke_1_2, s6, file, 'resources/gestures/I_am_a_robot.json').
next(group_5_joke_1_2, s6, "true", s7).

move(group_5_joke_1_2, s7, question).
moveConfig(group_5_joke_1_2, s7, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_1_2, s7, "Wat vind je van mijn show?").
next(group_5_joke_1_2, s7, "success", s8).
next(group_5_joke_1_2, s7, "fail", s8).

move(group_5_joke_1_2, s8, say).
text(group_5_joke_1_2, s8, "Dankjewel! Ik heb er zelf echt van genoten. Nu gaan we verder met de tweede grap.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 2.1 block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group_5_joke_2_1, [type=humor_experiment, function=introduction]).
move(group_5_joke_2_1, s1, question).
moveConfig(group_5_joke_2_1, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_2_1, s1, "Ik kan een dier voor je nadoen, en jij mag raden welk dier het is. Ben je klaar voor?").
next(group_5_joke_2_1, s1, "success", s2s).
next(group_5_joke_2_1, s1, "fail", s2f).

move(group_5_joke_2_1, s2s, say).
text(group_5_joke_2_1, s2s, "Prima! Hier komt-ie").
next(group_5_joke_2_1, s2s, "true",  s3).

move(group_5_joke_2_1, s2f, say).
text(group_5_joke_2_1, s2f, "Ga ik toch doen want het gaat echt leuk zijn! Hier komt-ie").
next(group_5_joke_2_1, s2f, "true",  s3).

move(group_5_joke_2_1, s3, say).
%TODO: cat
anim(group_5_joke_2_1,  s3, file, 'resources/gestures/cat.json').
audio(group_5_joke_2_1,  s3, file, 'resources/sounds/cat.wav').
leds(group_5_joke_2_1,  s3, reset).
next(group_5_joke_2_1,  s3, "true",  s4).

move(group_5_joke_2_1, s4, question).
moveConfig(group_5_joke_2_1, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_2_1, s4, "Kun jij raden welk dier het is?").
next(group_5_joke_2_1, s4, "success", s5).
next(group_5_joke_2_1, s4, "fail", s5).

move(group_5_joke_2_1, s5, say).
text(group_5_joke_2_1, s5, "Een kat! Ik ben gek op katten.").
next(group_5_joke_2_1, s5, "true",  s6).

move(group_5_joke_2_1, s6, question).
moveConfig(group_5_joke_2_1, s6, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_2_1, s6, "En wat is jouw favoriete dier?").
next(group_5_joke_2_1, s6, "success", s7).
next(group_5_joke_2_1, s6, "fail", s7).

move(group_5_joke_2_1, s7, say).
text(group_5_joke_2_1, s7, "Leuk! Dankjewel voor het delen. Ik vind het geweldig om over dieren en kinderen te leren.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 2.2 block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group_5_joke_2_2, [type=humor_experiment, function=introduction]).

move(group_5_joke_2_2, s1, question).
moveConfig(group_5_joke_2_2, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_2_2, s1, "Heb je ook zin in een grappige raadsel over een kat?").
next(group_5_joke_2_2, s1, "success", s2).
next(group_5_joke_2_2, s1, "fail", s2).

move(group_5_joke_2_2, s2, say).
text(group_5_joke_2_2, s2, "Leuk. Hier komt-ie.").
next(group_5_joke_2_2, s2, "true",  s3).

move(group_5_joke_2_2, s3, question).
moveConfig(group_5_joke_2_2, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_2_2, s3, "Wat is het favoriete eten van katten?").
next(group_5_joke_2_2, s3, "success", s4).
next(group_5_joke_2_2, s3, "fail", s4).

move(group_5_joke_2_2, s4, say).
text(group_5_joke_2_2, s4, "Ik heb gehoord dat een kat Beschuit met muisjes het lekkerst vindt! En liever met echte muisjes.").
next(group_5_joke_2_2, s4, "true",  s5).

move(group_5_joke_2_2, s5, say).
anim(group_5_joke_2_2, s5, file, 'resources/gestures/arm_close_mouth.json').
audio(group_5_joke_2_2, s5, file, 'resources/sounds/nao_laugh.wav').
leds(group_5_joke_2_2, s5, reset).
next(group_5_joke_2_2, s5, "true",  s6).

move(group_5_joke_2_2, s6, question).
moveConfig(group_5_joke_2_2, s6, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_2_2, s6, "Mag ik ook nog een grap over katten vertellen?").
next(group_5_joke_2_2, s6, "success", s7).
next(group_5_joke_2_2, s6, "fail", s7).

move(group_5_joke_2_2, s7, say).
text(group_5_joke_2_2, s7, "Leuk. Hier komt-ie. Er waren eens twee katten die in de woestijn zaten.").
next(group_5_joke_2_2, s7, "true", s8).

move(group_5_joke_2_2, s8, say).
text(group_5_joke_2_2, s8, "Terwijl ze naar het zand om hen heen keken, zei de ene kat tegen de andere: Kaatje!").
next(group_5_joke_2_2, s8, "true", s9).

%TODO: cat
%audio(group_5_joke_2_2,  s8a, file, 'resources/sounds/cat.wav').
%leds(group_5_joke_2_2,  s8a, reset).
%next(group_5_joke_2_2,  s8a, "true",  s9).

move(group_5_joke_2_2, s9, say).
text(group_5_joke_2_2, s9, "Er is overal zand! Deze plek voelt als een enorm grote kattenbak!").
next(group_5_joke_2_2, s9, "true", s10).

move(group_5_joke_2_2, s10, say).
anim(group_5_joke_2_2, s10, file, 'resources/gestures/arm_close_mouth.json').
audio(group_5_joke_2_2, s10, file, 'resources/sounds/badum_tss.wav').
next(group_5_joke_2_2, s10, "true", s11).

move(group_5_joke_2_2, s11, question).
moveConfig(group_5_joke_2_2, s11, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_2_2, s11, "Vond je mijn grapje ook beetje leuk?").
next(group_5_joke_2_2, s11, "success", s12).
next(group_5_joke_2_2, s11, "fail", s12).

move(group_5_joke_2_2, s12, say).
text(group_5_joke_2_2, s12, "Gelukkig. Dan gaan wij door naar laatste Grapje").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Robot: "Ik heb een leuke grap voor jullie over een robot met een verstopte neus. Luister goed!
% Op een dag kwam Robotje naar me toe en zei: 'Robot, mijn neus zit verstopt. 
% Kun jij me helpen?' Natuurlijk wilde ik hem graag helpen, dus ik zei: 'Zeker! Laten we samen op zoek gaan naar de oplossing!'
% We begonnen met het zoeken naar de verstopte neus. We keken onder stoelen, achter de deur en zelfs in de robotkast. 
% Maar hoe meer we zochten, hoe grappiger het werd. Want wat denk je? We konden geen neus vinden!
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 3.1 block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group_5_joke_3_1, [type=humor_experiment, function=joke]).

move(group_5_joke_3_1, s1, say).
text(group_5_joke_3_1, s1, "Ik heb een leuke grap voor je over een robot met een verstopte neus. Luister goed!").
next(group_5_joke_3_1, s1, "true",  s2).

move(group_5_joke_3_1, s2, say).
text(group_5_joke_3_1, s2, "Op een dag kwam mijn vriend Robotje naar me toe en zei: 'Leo, mijn neus zit verstopt. Kun jij me helpen?'").
next(group_5_joke_3_1, s2, "true",  s2a).

%TODO: apchi sound
move(group_5_joke_3_1, s2a, say).
anim(group_5_joke_3_1, s2a, file, 'resources/gestures/surprised.json').
next(group_5_joke_3_1, s2a, "true",  s3).

move(group_5_joke_3_1, s3, say).
text(group_5_joke_3_1, s3, "Natuurlijk wilde ik hem graag helpen, dus ik zei: 'Zeker! Laten we samen op zoek gaan naar de oplossing!'").
next(group_5_joke_3_1, s3, "true",  s4).

move(group_5_joke_3_1, s4, question).
moveConfig(group_5_joke_3_1, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_3_1, s4, "Een verstopte neus is toch niet leuk, hè?").
next(group_5_joke_3_1, s4, "success", s6).
next(group_5_joke_3_1, s4, "fail", s6).

move(group_5_joke_3_1, s6, say).
text(group_5_joke_3_1, s6, "We begonnen met het zoeken naar de verstopte neus.").

minidialog(group_5_joke_3_2, [type=humor_experiment, function=joke]).
move(group_5_joke_3_2, s1, say).
text(group_5_joke_3_2, s1, "We keken onder stoelen, achter de deur en zelfs in de robotkast.").
next(group_5_joke_3_2, s1, "true",  s2).

move(group_5_joke_3_2, s2, say).
text(group_5_joke_3_2, s2, "Maar hoe meer we zochten, hoe grappiger het werd. Want wat denk je? We konden geen neus vinden!").
next(group_5_joke_3_2, s2, "true",  s4).

move(group_5_joke_3_2, s4, question).
moveConfig(group_5_joke_3_2, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_3_2, s4, "Heb jij enig idee waarom dat zo is?").
next(group_5_joke_3_2, s4, "success", s5).
next(group_5_joke_3_2, s4, "fail", s5).

move(group_5_joke_3_2, s5, say).
text(group_5_joke_3_2, s5, "Nou, eigenlijk is het best logisch. Robotje had een verstopte neus, omdat hij een beetje verkouden was! Daarom was zijn neus zo goed verstopt. Het was een verborgen-neus-grapje! haha!").
next(group_5_joke_3_2, s5, "true",  s5a).

move(group_5_joke_3_2, s5a, say).
anim(group_5_joke_3_2, s5a, file, 'resources/gestures/arm_close_mouth.json').
audio(group_5_joke_3_2, s5a, file, 'resources/sounds/nao_laugh.wav').
leds(group_5_joke_3_2, s5a, reset).
next(group_5_joke_3_2, s5a, "true",  s6a).

move(group_5_joke_3_2, s6a, say).
text(group_5_joke_3_2, s6a, "En als ik zo eerlijk mag zijn - robots hebben ook geen neus in het echt!").
next(group_5_joke_3_2, s6a, "true",  s6).

move(group_5_joke_3_2, s6, question).
moveConfig(group_5_joke_3_2, s6, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_5_joke_3_2, s6, "Het is bijna tijd om afscheid te nemen. Mag ik nog één keer mijn robotlied voor je zingen?").
next(group_5_joke_3_2, s6, "success", s7).
next(group_5_joke_3_2, s6, "fail", s7).

move(group_5_joke_3_2, s7, say).
audio(group_5_joke_3_2, s7, file, 'resources/sounds/robot_3.wav').
anim(group_5_joke_3_2, s7, file, 'resources/gestures/ik_ben_een_robot.json').


% End jokes block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group_5_end, [type=humor_experiment, function=introduction]).
move(group_5_end, s1, say).
text(group_5_end, s1, "En dat was het voor vandaag! Bedankt voor het praten met mij en ik hoop dat je hebt genoten van onze gespreekje.").
next(group_5_end,  s1, "true",  s2).

move(group_5_end, s2, say).
text(group_5_end, s2, "Tot ziens, en blijf altijd genieten van een goede lach!.").
next(group_5_end,  s2, "true",  s3).

move(group_5_end, s3, say).
anim(group_5_end, s3, file, 'resources/gestures/wave1.json').
audio(group_5_end, s3, file, 'resources/sounds/the_end.wav').
leds(group_5_end, s3, reset).