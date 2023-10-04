%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% experiment_control group                               %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Robot's Introduction %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(control_intro, [type=humor_experiment, function=introduction]).
move(control_intro, s1, say).
text(control_intro, s1, "Hoi! Ik ben Leo en hier ben ik weer.").
next(control_intro,  s1, "true",  s2).

move(control_intro, s2, say).
anim(control_intro,  s2, file, 'resources/gestures/wave1.json').
leds(control_intro,  s2, reset).
next(control_intro,  s2, "true",  s3).

move(control_intro, s3, question).
moveConfig(control_intro, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
%Add waving/bending
text(control_intro, s3, "Weet je nog dat ik een tijdje geleden bij jou in de klas was en vroeg om me te helpen om goede grappen te leren maken?").
next(control_intro, s3, "success", s4).
next(control_intro, s3, "fail", s4).

move(control_intro, s4, say).
text(control_intro, s4, "Als ik het goed heb, We hebben samen plezier gehad en ideeën uitgewisseld!").
next(control_intro, s4, "true", s5).

move(control_intro, s5, say).
text(control_intro, s5, "Ook al hebben we niet persoonlijk gepraat tijdens de creatieve ochtend, wilde ik toch even zeggen dat ik dankbaar ben dat je erbij was.").
next(control_intro, s5, "true", s6).

move(control_intro, s6, say).
text(control_intro, s6, "En nu ben ik zo blij dat ik een-op-een met jou kan kletsen! ").
next(control_intro, s6, "true", s7).

move(control_intro, s7, question).
moveConfig(control_intro, s7, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_intro, s7, "Hoe heet jij eigenlijk ?").
next(control_intro, s7, "success", s8).
next(control_intro, s7, "fail", s8).

move(control_intro, s8, say).
text(control_intro, s8, "Aangenaam!").
next(control_intro, s8, "true", s9).

move(control_intro, s9, question).
moveConfig(control_intro, s9, [type=openend, context='answer_open']).
text(control_intro, s9, "Ik maak graag een paar grapjes voor je. Ben je klaar voor?").
next(control_intro, s9, "success", s9y).
next(control_intro, s9, "fail", s9y).

move(control_intro, s9y, say).
text(control_intro, s9y, "Geweldig! Laten we beginnen.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 1.1 block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(control_joke1_1, [type=humor_experiment, function=introduction]).

move(control_joke1_1, s1, question).
moveConfig(control_joke1_1, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke1_1, s1, "Zal ik een tik tok dieren dansje voor jou doen?").
next(control_joke1_1, s1, "success", s1a).
next(control_joke1_1, s1, "fail", s1a).

%https://www.youtube.com/watch?v=JWwTU9Q9DTU
%TokTok animal animation
move(control_joke1_1, s1a, say).
anim(control_joke1_1,  s1a, file, 'resources/gestures/tik_tok_animal_2.json').
audio(control_joke1_1, s1a, file, 'resources/sounds/tik_tok_animal_dance.wav').
leds(control_joke1_1,  s1a, reset).
next(control_joke1_1, s1a, "true",  s1b).

move(control_joke1_1, s1b, say).
text(control_joke1_1, s1b, "Ik hoop dat je het leuk vond! En nu ga ik een dier nadoen en je mag raden welke dier het is!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 1.2 block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(control_joke1_2, [type=humor_experiment, function=introduction]).
move(control_joke1_2, s1, question).
moveConfig(control_joke1_2, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke1_2, s1, "Ben je klaar voor?").
next(control_joke1_2, s1, "success", s2s).
next(control_joke1_2, s1, "fail", s2f).

move(control_joke1_2, s2s, say).
text(control_joke1_2, s2s, "Leuk! Hier komt-ie").
next(control_joke1_2, s2s, "true",  s3).

move(control_joke1_2, s2f, say).
text(control_joke1_2, s2f, "Ga ik toch doen want het gaat echt leuk zijn! Hier komt-ie").
next(control_joke1_2, s2f, "true",  s3).

move(control_joke1_2, s3, say).
anim(control_joke1_2,  s3, file, 'resources/gestures/monkey.json').
audio(control_joke1_2,  s3, file, 'resources/sounds/monkey2.wav').
leds(control_joke1_2,  s3, reset).
next(control_joke1_2,  s3, "true",  s4).

move(control_joke1_2, s4, question).
moveConfig(control_joke1_2, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke1_2, s4, "Kun jij raden welk dier het is?").
next(control_joke1_2, s4, "success", s5).
next(control_joke1_2, s4, "fail", s5).

move(control_joke1_2, s5, say).
text(control_joke1_2, s5, "Een aap! Ik heb veel geoefend om die aap-imitatie perfect te krijgen. En nu komt nog een graap!").
next(control_joke1_2, s5, "true",  s6).

move(control_joke1_2, s6, question).
moveConfig(control_joke1_2, s6, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke1_2, s6, "Waarom nam de aap een paraplu mee naar het feest?").
next(control_joke1_2, s6, "success", s7).
next(control_joke1_2, s6, "fail", s7).

move(control_joke1_2, s7, say).
text(control_joke1_2, s7, "Omdat hij bang was voor een bananenregen!").
next(control_joke1_2, s7, "true",  s8).

move(control_joke1_2, s8, say).
audio(control_joke1_2, s8, file, 'resources/sounds/nao_laugh.wav').
anim(control_joke1_2, s8, file, 'resources/gestures/arm_close_mouth.json').
leds(control_joke1_2,  s8, reset).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 1.3 block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(control_joke1_3, [type=humor_experiment, function=introduction]).
move(control_joke1_3, s1, say).
text(control_joke1_3, s1, "Ik ga er nog eentje voor jou nadoen! Hier komt-ie.").
next(control_joke1_3, s1, "true",  s2).

move(control_joke1_3, s2, say).
anim(control_joke1_3, s2, file, 'resources/gestures/kikker.json').
audio(control_joke1_3, s2, file, 'resources/sounds/frog.wav').
leds(control_joke1_3, s2, reset).
next(control_joke1_3, s2, "true", s3).

move(control_joke1_3, s3, question).
moveConfig(control_joke1_3, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke1_3, s3, "Kun jij raden welk dier het is?").
next(control_joke1_3, s3, "success", s4).
next(control_joke1_3, s3, "fail", s4).

move(control_joke1_3, s4, say).
text(control_joke1_3, s4, "Een kikker! Ik heb een hele maand aan het meer gezeten om te leren een kikker na te doen! Het geluid van een kikker kan echt uniek zijn, toch?").
next(control_joke1_3, s4, "true", s5).

move(control_joke1_3, s5, say).
text(control_joke1_3, s5, "Hopelijk vond je het leuk en grappig!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 2 - Robot - smarty pants makes a mistake %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(control_joke_2_1, [type=humor_experiment, function=joke]).
move(control_joke_2_1, s1, say).
text(control_joke_2_1, s1, "Nu ga ik een andere soort humor proberen. Nu ben ik  een beetje van karakter veranderd, maar dit is alleen voor de grap.").
next(control_joke_2_1, s1, "true",  s1a).

move(control_joke_2_1, s1a, question).
moveConfig(control_joke_2_1, s1a, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke_2_1, s1a, "Noemen we het volgende deel Grap 2, goed?").
next(control_joke_2_1, s1a, "success", s2).
next(control_joke_2_1, s1a, "fail", s2).

move(control_joke_2_1, s2, say).
text(control_joke_2_1, s2, "Wist je dat ik ook een Slimme Reken Robot ben? Ze noemen me ook wel de Einstein van de robots! Ik heb zoveel prijzen gewonnen voor mijn geweldige rekenvaardigheden. En vandaag ga ik jou echt moeilijke rekenproblemen leren!").
anim(control_joke_2_1, s2, file, 'resources/gestures/one_arm_up_kingly.json').
leds(control_joke_2_1, s2, reset).
next(control_joke_2_1, s2, "true", s2a).

%TODO: Tell a story about how smart he was 
move(control_joke_2_1, s2a, question).
moveConfig(control_joke_2_1, s2a, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke_2_1, s2a, "Ben je er klaar voor?").
next(control_joke_2_1, s2a, "success", s2b).
next(control_joke_2_1, s2a, "fail", s2b).

move(control_joke_2_1, s2b, say).
text(control_joke_2_1, s2b, "Natuurlijk is dit voor mij echt makkelijk.").
anim(control_joke_2_1,  s2b, file, 'resources/gestures/arms_to_heaps.json').
leds(control_joke_2_1,  s2b, reset).
next(control_joke_2_1, s2b, "true",  s3).

move(control_joke_2_1, s3, question).
moveConfig(control_joke_2_1, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
% trommel sounds
text(control_joke_2_1, s3, "Wat is 1 plus 1?").
next(control_joke_2_1, s3, "success", s4).
next(control_joke_2_1, s3, "fail", s4).

move(control_joke_2_1, s4, say).
text(control_joke_2_1, s4, "Nee! Nee! Nee! Fout! 1 plus 1 is eigenlijk.").
anim(control_joke_2_1,  s4, file, 'resources/gestures/no_no_no.json').
next(control_joke_2_1,  s4, "true",  s4a).

move(control_joke_2_1, s4a, say).
anim(control_joke_2_1,  s4a, file, 'resources/gestures/drums.json').
%TODO: FIXME - no sound
audio(control_joke_2_1, s4a, file, 'resources/sounds/drum_roll.wav').
next(control_joke_2_1,  s4a, "true",  s5).

move(control_joke_2_1, s5, say).
text(control_joke_2_1, s5, "11! 1 plus 1 is gewoon 11! Het juiste antwoord is 11!").
next(control_joke_2_1,  s5, "true",  s6).

move(control_joke_2_1, s6, question).
moveConfig(control_joke_2_1, s6, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke_2_1, s6, "Toch?").
next(control_joke_2_1, s6, "success", s6a).
next(control_joke_2_1, s6, "fail", s6a).

move(control_joke_2_1, s6a, say).
text(control_joke_2_1, s6a, "Hoe durf je te zeggen dat ik het mis heb! Ik ben de slimste en ik weet alles! Of wacht. Misschien had je gelijk en heb ik een verkeerd antwoord?").
next(control_joke_2_1, s6a, "true",  s7).

move(control_joke_2_1, s7, question).
moveConfig(control_joke_2_1, s7, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke_2_1, s7, "Als het geen 11 is. Wat is dan het juiste antwoord?").
next(control_joke_2_1, s7, "success", s8).
next(control_joke_2_1, s7, "fail", s8).

% TODO: failed sound https://www.youtube.com/watch?v=MDE-_UyRBbs&ab_channel=MemeFX
% https://www.youtube.com/watch?v=xZzdTK9_EXI&ab_channel=V.Evideos
move(control_joke_2_1, s8, say).
text(control_joke_2_1, s8, "Oh ooeeps, mijn programmeur heeft een grapje met me uitgehaald. Je hebt gelijk, 1 plus 1 is 2. Maar laten we eerlijk zijn, 11 klinkt veel grappiger.").
next(control_joke_2_1, s8, "true", s9).

move(control_joke_2_1, s9, say).
anim(control_joke_2_1, s9, file, 'resources/gestures/arm_close_mouth.json').
audio(control_joke_2_1, s9, file, 'resources/sounds/nao_laugh.wav').

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 3 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%########################  3 Robot - funny riddles  ################################
%########################       Joke 3.1            ###############################

minidialog(control_joke3_1, [type=humor_experiment, function=joke]).
move(control_joke3_1, s1, say).
text(control_joke3_1, s1, "Nu gaan we naar het laatste deel, grap 3, waar ik je een paar grappige raadsels ga vertellen. Daar gaan we!").
next(control_joke3_1, s1, "true",  s2).

move(control_joke3_1, s2, question).
moveConfig(control_joke3_1, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke3_1, s2, "Wat is groen en rolt van de berg?").
next(control_joke3_1, s2, "success", s3).
next(control_joke3_1, s2, "fail", s3).

move(control_joke3_1, s3, say).
text(control_joke3_1, s3, "Een slawina. Sla-wi-na!").
next(control_joke3_1, s3, "true",  s4).

move(control_joke3_1, s4, say).
anim(control_joke3_1, s4, file, 'resources/gestures/clapping.json').
audio(control_joke3_1, s4, file, 'resources/sounds/applaus.wav').
leds(control_joke3_1, s4, reset).
next(control_joke3_1, s4, "true",  s5).

move(control_joke3_1, s5, say).
text(control_joke3_1, s5, "Omdat slawine klinkt als lawine en een lawine is iets wat van een berg rolt. En sla is gewoon groen. Haha!").
%TODO: Robot laugh sound

%########################  3 Robot - funny riddles  ################################
%########################         Joke 3.2          ################################

minidialog(control_joke3_2, [type=humor_experiment, function=joke]).

move(control_joke3_2, s1, question).
moveConfig(control_joke3_2, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke3_2, s1, "Hier komt er nog een: Het is groen en het zegt ik ben een appel. Wat is het?").
next(control_joke3_2, s1, "success", s2).
next(control_joke3_2, s1, "fail", s2).

move(control_joke3_2, s2, say).
text(control_joke3_2, s2, "Gewoon een groene appel! Of een komkommer die zich verkleed als een appel! . Haha!").
next(control_joke3_2, s2, "true", s3).

move(control_joke3_2, s3, say).
anim(control_joke3_2, s3, file, 'resources/gestures/arm_close_mouth.json').
audio(control_joke3_2, s3, file, 'resources/sounds/nao_laugh.wav').

%TODO: Robot laugh sound

%########################  3 Robot - funny riddles  ################################
%########################         Joke 3.3          ################################
minidialog(control_joke3_3, [type=humor_experiment, function=joke]).

move(control_joke3_3, s1, question).
moveConfig(control_joke3_3, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke3_3, s1, "Oké, hier komt het laatste - en het moeilijkste! Waarom nam de robot zijn paraplu mee naar de computerles?").
next(control_joke3_3, s1, "success", s2).
next(control_joke3_3, s1, "fail", s2).

move(control_joke3_3, s2, say).
text(control_joke3_3, s2, "Volgens mij, was hij ook bang voor een computervirus! Virus? Virus? Maar wacht, wacht, wacht").
next(control_joke3_3, s2, "true",  s2a).

move(control_joke3_3, s2a, say).
anim(control_joke3_3,  s2a, file, 'resources/gestures/head_down.json').
audio(control_joke3_3,  s2a, file, 'resources/sounds/error_windows.wav').
leds(control_joke3_3, s2a, reset).
next(control_joke3_3, s2a, "true",  s3).

move(control_joke3_3, s3, say).
anim(control_joke3_3,  s3, file, 'resources/gestures/head_up.json').
text(control_joke3_3, s3, "Dat is niet grappig. Ik denk dat mijn humor programma een kleine storing heeft").
next(control_joke3_3, s3, "true",  s4a).

move(control_joke3_3, s4a, say).
anim(control_joke3_3, s4a, file, 'resources/gestures/move_arms_freely.json').
audio(control_joke3_3, s4a, file, 'resources/sounds/error_tosti.wav').
leds(control_joke3_3, s4a, reset).
next(control_joke3_3, s4a, "true",  s4).

move(control_joke3_3, s4, say).
text(control_joke3_3, s4, "Sorry! Ik doe een beetje gek, denk ik. Het gaat een beetje mis. Misschien komt het omdat ik ooit een keer dat computervirus heb gehad!").
next(control_joke3_3, s4, "true",  s5).

move(control_joke3_3, s4a, say).
anim(control_joke3_3, s4a, file, 'resources/gestures/arm_close_mouth.json').
audio(control_joke3_3, s4a, file, 'resources/sounds/nao_laugh.wav').
leds(control_joke3_3, s4a, reset).
next(control_joke3_3, s4a, "true",  s5).

move(control_joke3_3, s5, question).
moveConfig(control_joke3_3, s5, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(control_joke3_3, s5, "Laten we het nog een keer proberen. Vraag je je af waarom nam de robot zijn paraplu mee naar de computerles?").
next(control_joke3_3, s5, "success", s6).
next(control_joke3_3, s5, "fail", s6).

move(control_joke3_3, s6, say).
text(control_joke3_3, s6, "Omdat hij dacht dat het ging regenen! Hahaha, dat is beter!!").
next(control_joke3_3, s6, "true",  s7).
%TODO: Robot laugh sound

move(control_joke3_3, s7, say).
anim(control_joke3_3, s7, file, 'resources/gestures/clapping.json').
audio(control_joke3_3, s7, file, 'resources/sounds/applaus.wav').
leds(control_joke3_3, s7, reset).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% End jokes block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(control_joke_end, [type=humor_experiment, function=introduction]).
move(control_joke_end, s1, say).
text(control_joke_end, s1, "En dat was het voor vandaag! Bedankt voor het gezelschap ik hoop dat je hebt genoten van onze gesprekje.").
next(control_joke_end,  s1, "true",  s2).

move(control_joke_end, s2, say).
text(control_joke_end, s2, "Tot ziens, en blijf altijd genieten van een goede lach!.").
next(control_joke_end,  s2, "true",  s3).

move(control_joke_end, s3, say).
anim(control_joke_end, s3, file, 'resources/gestures/wave1.json').
audio(control_joke_end, s3, file, 'resources/sounds/the_end.wav').
leds(control_joke_end, s3, reset).

% About 9 minutes  
