%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% experiment groep 5                                     %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Robot's Introduction %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group_6_intro, [type=humor_experiment, function=introduction]).
move(group_6_intro, s1, say).
text(group_6_intro, s1, "Hoi! Ik ben Leo en hier ben ik weer.").
next(group_6_intro,  s1, "true",  s2).

move(group_6_intro, s2, say).
anim(group_6_intro,  s2, file, 'resources/gestures/wave1.json').
leds(group_6_intro,  s2, reset).
next(group_6_intro,  s2, "true",  s3).

move(group_6_intro, s3, question).
moveConfig(group_6_intro, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
%Add waving/bending
text(group_6_intro, s3, "Weet je nog dat ik een tijdje geleden bij jou in de klas was, en vroeg om me te helpen om goede grappen te leren maken?").
next(group_6_intro, s3, "success", s4).
next(group_6_intro, s3, "fail", s4).

move(group_6_intro, s4, say).
text(group_6_intro, s4, "Als ik het goed heb, We hebben samen plezier gehad en ideeën uitgewisseld!").
next(group_6_intro, s4, "true", s5).

move(group_6_intro, s5, say).
text(group_6_intro, s5, "Ook al hebben we niet persoonlijk gepraat tijdens de creatieve ochtend, wilde ik toch even zeggen dat ik dankbaar ben dat je erbij was.").
next(group_6_intro, s5, "true", s6).

move(group_6_intro, s6, say).
text(group_6_intro, s6, "En nu ben ik zo blij dat ik een-op-een met jou kan kletsen!").
next(group_6_intro, s6, "true", s7).

move(group_6_intro, s7, question).
moveConfig(group_6_intro, s7, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_6_intro, s7, "Hoe heet jij eigenlijk ?").
next(group_6_intro, s7, "success", s8).
next(group_6_intro, s7, "fail", s8).

move(group_6_intro, s8, say).
text(group_6_intro, s8, "Aangenaam!").
next(group_6_intro, s8, "true", s9).

move(group_6_intro, s9, question).
moveConfig(group_6_intro, s9, [type=openend, context='answer_open']).
text(group_6_intro, s9, "Ik maak graag een paar grapjes voor je. Ben je klaar voor?").
next(group_6_intro, s9, "success", s9y).
next(group_6_intro, s9, "fail", s9y).

move(group_6_intro, s9y, say).
text(group_6_intro, s9y, "Geweldig! Laten we beginnen.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 1 block Moppen - Konijn Dropjes
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group_6_joke_1_1, [type=humor_experiment, function=joke]).
move(group_6_joke_1_1, s1, say).
text(group_6_joke_1_1, s1, "Mijn eerste grapje is eigelijk een verhaal. Dit gaat over een meisje dat elke dag een 'drop' snoepje naar school meeneemt.").
next(group_6_joke_1_1, s1, "true",  s2).

move(group_6_joke_1_1, s2, say).
text(group_6_joke_1_1, s2, "Maar er is één probleem.").
anim(group_6_joke_1_1, s2, file, 'resources/gestures/one_finger_up.json').
next(group_6_joke_1_1, s2, "true",  s3).

move(group_6_joke_1_1, s3, say).
text(group_6_joke_1_1, s3, "De jufvrouw pakt haar dropjes altijd af en eet ze op tijdens de pauze!").
next(group_6_joke_1_1, s3, "true",  s4).

move(group_6_joke_1_1, s4, question).
moveConfig(group_6_joke_1_1, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_6_joke_1_1, s4, "Dat is natuurlijk niet eerlijk, toch?").
anim(group_6_joke_1_1, s2, file, 'resources/gestures/surprised.json').
next(group_6_joke_1_1, s4, "success", s5).
next(group_6_joke_1_1, s4, "fail", s5).

move(group_6_joke_1_1, s5, say).
text(group_6_joke_1_1, s5, "Ik vind het echt stout van die juf, zeg!").
next(group_6_joke_1_1, s5, "true",  s6).

move(group_6_joke_1_1, s6, say).
text(group_6_joke_1_1, s6, "Nou, op een dag besluit het meisje om geen dropje meer mee te nemen. En dan gebeurt er iets grappigs. ").
next(group_6_joke_1_1, s6, "true",  s7).

move(group_6_joke_1_1, s7, say).
text(group_6_joke_1_1, s7, "De juf, die altijd uitkeek naar haar dagelijkse traktatie, is teleurgesteld en vraagt aan het meisje: 'Zijn de dropjes op?' ").
next(group_6_joke_1_1, s7, "true",  s8).

move(group_6_joke_1_1, s8, say).
text(group_6_joke_1_1, s8, "En het meisje antwoordt met iets heel verrassends.").
next(group_6_joke_1_1, s8, "true",  s8a).

move(group_6_joke_1_1, s8a, say).
text(group_6_joke_1_1, s8a, "Ze zegt: 'Nee, juf, de dropjes zijn niet op. Maar ik bracht nooit een dropje mee - het was iets van mijn konijn. Maar helaas is mijn konijn gisteren overleden.'").
next(group_6_joke_1_1, s8a, "true",  s9).

move(group_6_joke_1_1, s9, say).
anim(group_6_joke_1_1, s9, file, 'resources/gestures/arm_close_mouth.json').
audio(group_6_joke_1_1, s9, file, 'resources/sounds/badum_tss.wav').
leds(group_6_joke_1_1, s9, reset).
next(group_6_joke_1_1, s9, "true",  s10).

move(group_6_joke_1_1, s10, say).
text(group_6_joke_1_1, s10, "Dus vanaf dat moment ging de juf geen dropjes meer afpakken. Anders zou ze weleens iets vies kunnen eten, zoals gedroogte konijn poepjes!").
next(group_6_joke_1_1, s10, "true",  s11).

move(group_6_joke_1_1, s11, say).
anim(group_6_joke_1_1, s11, file, 'resources/gestures/arm_close_mouth.json').
audio(group_6_joke_1_1, s11, file, 'resources/sounds/nao_laugh.wav').
leds(group_6_joke_1_1, s11, reset).
next(group_6_joke_1_1, s11, "true",  s12).

move(group_6_joke_1_1, s12, say).
text(group_6_joke_1_1, s12, "En trouwens, over konijntjes gesproken.").

%########################   ################################
minidialog(group_6_joke_1_2, [type=humor_experiment, function=joke]).

move(group_6_joke_1_2, s1, question).
moveConfig(group_6_joke_1_2, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_6_joke_1_2, s1, "Ik heb eigenlijk een klein TikTok dansje voor je, met verschillende dieren en ook met een konijn erbij. Mag ik het aan je laten zien?").
next(group_6_joke_1_2, s1, "success", s2).
next(group_6_joke_1_2, s1, "fail", s2).

move(group_6_joke_1_2, s2, say).
text(group_6_joke_1_2, s2, "Hier komt-ie!").
next(group_6_joke_1_2, s2, "true", s3).

move(group_6_joke_1_2, s3, say).
anim(group_6_joke_1_2, s3, file, 'resources/gestures/tik_tok_animal_2.json').
audio(group_6_joke_1_2, s3, file, 'resources/sounds/tik_tok_animal_dance.wav').
leds(group_6_joke_1_2, s3, reset).
next(group_6_joke_1_2, s3, "true", s4).

move(group_6_joke_1_2, s4, question).
moveConfig(group_6_joke_1_2, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_6_joke_1_2, s4, "Vond je mijn dansje ook beetje leuk?").
next(group_6_joke_1_2, s4, "success", s5).
next(group_6_joke_1_2, s4, "fail", s5).

move(group_6_joke_1_2, s5, say).
text(group_6_joke_1_2, s5, "Gelukkig. Dan gaan wij door naar Grapje 2 - en het gaat over iets helemaal anders.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 2 - Pokimon
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(group_6_joke_2_1, [type=humor_experiment, function=joke]).
move(group_6_joke_2_1, s1, say).
text(group_6_joke_2_1, s1, "Ik wil graag iets grappigs proberen. Ik kan eigelijk een Pikachu voor jou nedoen, de bekende Pokimon!").
next(group_6_joke_2_1, s1, "true",  s2).

move(group_6_joke_2_1, s2, question).
moveConfig(group_6_joke_2_1, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_6_joke_2_1, s2, "Mag ik je het laten zien?").
next(group_6_joke_2_1, s2, "success", s2s).
next(group_6_joke_2_1, s2, "fail", s2f).

move(group_6_joke_2_1, s2s, say).
text(group_6_joke_2_1, s2s, "Leuk! Hier komt-ie").
next(group_6_joke_2_1, s2s, "true",  s3).

move(group_6_joke_2_1, s2f, say).
text(group_6_joke_2_1, s2f, "Ga ik toch doen want het gaat echt leuk zijn! Hier komt-ie").
next(group_6_joke_2_1, s2f, "true",  s3).

move(group_6_joke_2_1, s3, say).
anim(group_6_joke_2_1, s3, file, 'resources/gestures/pika_pika.json').
audio(group_6_joke_2_1, s3, file, 'resources/sounds/pika_funny.wav').
next(group_6_joke_2_1, s3, "true",  s4).

move(group_6_joke_2_1, s4, say).
text(group_6_joke_2_1, s4, "Oh nee, het gaat een beetje mis! Ik ga het nog een keer proberen.").
next(group_6_joke_2_1, s4, "true",  s5).

% https://youtu.be/VRdsKe1kBpo
move(group_6_joke_2_1, s5, say).
anim(group_6_joke_2_1, s5, file, 'resources/gestures/pika_scary_1.json').
audio(group_6_joke_2_1, s5, file, 'resources/sounds/pika_scary_1.wav').
leds(group_6_joke_2_1, s5, reset).
next(group_6_joke_2_1, s5, "true",  s5a).

move(group_6_joke_2_1, s5a, say).
anim(group_6_joke_2_1, s5a, file, 'resources/gestures/macarena.json').
audio(group_6_joke_2_1, s5a, file, 'resources/sounds/pika_pika.wav').
next(group_6_joke_2_1, s5a, "true",  s6).

move(group_6_joke_2_1, s6, say).
text(group_6_joke_2_1, s6, "Het gaat nog steeds mis! Misschien moet ik iets anders proberen.").

minidialog(group_6_joke_2_2, [type=humor_experiment, function=joke]).

move(group_6_joke_2_2, s1, question).
moveConfig(group_6_joke_2_2, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_6_joke_2_2, s1, "Heb je zin in een grappige raadsel?").
next(group_6_joke_2_2, s1, "success", s2).
next(group_6_joke_2_2, s1, "fail", s2).

move(group_6_joke_2_2, s2, say).
text(group_6_joke_2_2, s2, "Hier komt-ie! ").
next(group_6_joke_2_2, s2, "true",  s3).

% Wat zegt Pikachu als hij de trein mist?
% "Pika-pika-choo!"
% https://www.tiktok.com/@netflixgeeked/video/7157035077858282754?q=pickachu%20sound&t=1688653158067
move(group_6_joke_2_2, s3, question).
moveConfig(group_6_joke_2_2, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_6_joke_2_2, s3, "Wat zegt Pikachu als hij de trein mist?").
anim(group_6_joke_2_2, s3, file, 'resources/gestures/surprised.json').
next(group_6_joke_2_2, s3, "success", s4).
next(group_6_joke_2_2, s3, "fail", s4).

move(group_6_joke_2_2, s4, say).
text(group_6_joke_2_2, s4, "Hij zegt: 'Pika-pika!'").
audio(group_6_joke_2_2, s4, file, 'resources/sounds/chuchu_train_slow.wav').
next(group_6_joke_2_2, s4, "true",  s5).

% choo choo train https://www.youtube.com/watch?v=qCSJ09Sr18w&t=1s&ab_channel=ZappyZoo
move(group_6_joke_2_2, s5, say).
audio(group_6_joke_2_2, s5, file, 'resources/sounds/chuchu_train_1.wav').
next(group_6_joke_2_2, s5, "true",  s7).

%move(group_6_joke_2_2, s6, say).
%audio(group_6_joke_2_2, s6, file, 'resources/sounds/pika_funny.wav').
%next(group_6_joke_2_2, s6, "true",  s7).

move(group_6_joke_2_2, s7, say).
anim(group_6_joke_2_2, s7, file, 'resources/gestures/arm_close_mouth.json').
audio(group_6_joke_2_2, s7, file, 'resources/sounds/nao_laugh.wav').
leds(group_6_joke_2_2, s7, reset).


minidialog(group_6_joke_2_3, [type=humor_experiment, function=joke]).
move(group_6_joke_2_3, s1, question).
moveConfig(group_6_joke_2_3, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_6_joke_2_3, s1, "En nu probeer ik mijn Pikachu act weer. En jij mag natuurlijk ook meedoen! Ben je klaar voor?").
next(group_6_joke_2_3, s1, "success", s2).
next(group_6_joke_2_3, s1, "fail", s2).

move(group_6_joke_2_3, s2, say).
text(group_6_joke_2_3, s2, "Pika-pika!!").
audio(group_6_joke_2_3, s2, file, 'resources/sounds/pika_pika.wav').
anim(group_6_joke_2_3, s2, file, 'resources/gestures/pika_pika.json').
next(group_6_joke_2_3, s2, "true",  s3).

move(group_6_joke_2_3, s3, say).
audio(group_6_joke_2_3, s3, file, 'resources/sounds/pika_pika.wav').
anim(group_6_joke_2_3, s3, file, 'resources/gestures/pika_pika.json').
next(group_6_joke_2_3, s3, "true",  s4).

%move(group_6_joke_2_3, s3, say).
%audio(group_6_joke_2_3, s3, file, 'resources/sounds/pika_pika.wav').
%anim(group_6_joke_2_3, s3, file, 'resources/gestures/pika_pika.json').
%next(group_6_joke_2_3, s3, "true",  s4).

move(group_6_joke_2_3, s4, say).
text(group_6_joke_2_3, s4, "Gelukt! Nu ben ik blij mee. Hopelijk vond jij het ook leuk!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%     Joke 3 - scary joke - nr 52 - Blood vinger
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group_6_joke_3_1, [type=humor_experiment, function=joke]).

move(group_6_joke_3_1, s1, question).
moveConfig(group_6_joke_3_1, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_6_joke_3_1, s1, "Nu ga ik een andere soort humor proberen. Noemen we het volgende laatste deel - Grap 3, goed?").
next(group_6_joke_3_1, s1, "success", s2).
next(group_6_joke_3_1, s1, "fail", s2).

move(group_6_joke_3_1, s2, say).
text(group_6_joke_3_1, s2, "Hier komt een enge en spanennde verhaal!").
next(group_6_joke_3_1, s2, "true",  s3).

%scary tension sound 
move(group_6_joke_3_1, s3, say).
audio(group_6_joke_3_1, s3, file, 'resources/sounds/suspence_long.wav').
next(group_6_joke_3_1, s3, "true",  s4).

%Oké, hier gaat het... Bloedvinger belde met de telefoon
move(group_6_joke_3_1, s4, say).
text(group_6_joke_3_1, s4, "Het gaat over een jongen en Bloedvinder. Bloedvinger belde met de telefoon.").
anim(group_6_joke_3_1, s4, file, 'resources/gestures/one_finger_up.json').
next(group_6_joke_3_1, s4, "true", s5).

move(group_6_joke_3_1, s5, say).
audio(group_6_joke_3_1, s5, file, 'resources/sounds/phone_call_scary.wav').
next(group_6_joke_3_1, s5, "true",  s6).

move(group_6_joke_3_1, s6, say).
text(group_6_joke_3_1, s6, "Hij zei: 'Ik ben er over 2 minuten'. Het jongetje verstopte zich in het derde keukenkastje.").
audio(group_6_joke_3_1, s6, file, 'resources/sounds/suspence_long.wav').
next(group_6_joke_3_1, s6, "true",  s8).

% door sound 

move(group_6_joke_3_1, s8, say).
audio(group_6_joke_3_1, s8, file, 'resources/sounds/door_sound.wav').
text(group_6_joke_3_1, s8, "De jongen hoorde de deur.").
next(group_6_joke_3_1, s8, "true",  s9).

move(group_6_joke_3_1, s9, say).
audio(group_6_joke_3_1, s9, file, 'resources/sounds/suspence_long.wav').
text(group_6_joke_3_1, s9, "'Ik ben er al!': Zei Bloedvinger.").

minidialog(group_6_joke_3_2, [type=humor_experiment, function=introduction]).
move(group_6_joke_3_2, s1, say).
text(group_6_joke_3_2, s1, "Hij keek in het eerstste keukenkastje - niks.").
anim(group_6_joke_3_2, s4, file, 'resources/gestures/arms_to_face_scared.json').
audio(group_6_joke_3_2, s1, file, 'resources/sounds/tension_sound_3.wav').
next(group_6_joke_3_2, s1, "true",  s3).

move(group_6_joke_3_2, s3, say).
text(group_6_joke_3_2, s3, "Hij keek in het tweede keukenkastje - niks.").
audio(group_6_joke_3_2, s3, file, 'resources/sounds/tension_sound_3.wav').
next(group_6_joke_3_2, s3, "true",  s4).

%Hij keek in het 3de keukenkastje en toen zag Bloedvinger de jongen zitten en toen zei Bloedvinger: "Mag ik een pleister?. Einde. “
move(group_6_joke_3_2, s4, say).
text(group_6_joke_3_2, s4, "Hij keek in het derde keukenkastje - en toen zag Bloedvinger de jongen zitten.").
next(group_6_joke_3_2, s4, "true",  s5).

%drawer
move(group_6_joke_3_2, s5, say).
anim(group_6_joke_3_2, s5, file, 'resources/gestures/arms_to_face_scared_2.json').
audio(group_6_joke_3_2, s5, file, 'resources/sounds/tension_sound_3.wav').
next(group_6_joke_3_2, s5, "true",  s6).

move(group_6_joke_3_2, s6, say).
text(group_6_joke_3_2, s6, "En toen zei Bloedvinger: 'Ik heb bloed! Mag ik alsjeblieft een pleister?'").
anim(group_6_joke_3_2, s6, file, 'resources/gestures/one_finger_up.json').
next(group_6_joke_3_2, s6, "true",  s7).

move(group_6_joke_3_2, s7, say).
anim(group_6_joke_3_2, s7, file, 'resources/gestures/arm_close_mouth.json').
audio(group_6_joke_3_2, s7, file, 'resources/sounds/nao_laugh.wav').
leds(group_6_joke_3_2, s7, reset).
next(group_6_joke_3_2, s7, "true",  s8).

move(group_6_joke_3_2, s8, say).
text(group_6_joke_3_2, s8, "Ik hoop dat mijn spannende verhaal uiteindelijk grappig is geworden!").

% End jokes block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group_6_end, [type=humor_experiment, function=introduction]).
move(group_6_end, s1, say).
text(group_6_end, s1, "En dat was het voor vandaag! Bedankt voor het praten met mij en ik hoop dat je hebt genoten van onze gespreekje.").
next(group_6_end,  s1, "true",  s2).

move(group_6_end, s2, say).
text(group_6_end, s2, "Tot ziens, en blijf altijd genieten van een goede lach!.").
next(group_6_end,  s2, "true",  s3).

move(group_6_end, s3, say).
anim(group_6_end, s3, file, 'resources/gestures/wave1.json').
audio(group_6_end, s3, file, 'resources/sounds/the_end.wav').
leds(group_6_end, s3, reset).