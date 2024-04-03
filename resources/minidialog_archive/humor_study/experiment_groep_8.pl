%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% experiment groep 8                                     %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Robot's Introduction %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(group8_intro, [type=humor_experiment, function=introduction]).
move(group8_intro, s1, say).
text(group8_intro, s1, "Hoi! Ik ben Leo en hier ben ik weer.").
next(group8_intro,  s1, "true",  s2).

move(group8_intro, s2, say).
anim(group8_intro,  s2, file, 'resources/gestures/wave1.json').
leds(group8_intro,  s2, reset).
next(group8_intro,  s2, "true",  s3).

move(group8_intro, s3, question).
moveConfig(group8_intro, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
%Add waving/bending
text(group8_intro, s3, "Weet je nog dat ik een tijdje geleden bij jou in de klas was en vroeg om me te helpen om goede grappen te leren maken?").
next(group8_intro, s3, "success", s4).
next(group8_intro, s3, "fail", s4).

move(group8_intro, s4, say).
text(group8_intro, s4, "Als ik het goed heb, We hebben samen plezier gehad en ideeën uitgewisseld!").
next(group8_intro, s4, "true", s5).

move(group8_intro, s5, say).
text(group8_intro, s5, "Ook al hebben we niet persoonlijk gepraat tijdens de creatieve ochtend, wilde ik toch even zeggen dat ik dankbaar ben dat je erbij was.").
next(group8_intro, s5, "true", s6).

move(group8_intro, s6, say).
text(group8_intro, s6, "En nu ben ik zo blij dat ik een-op-een met jou kan kletsen! \pau=300\ ").
next(group8_intro, s6, "true", s7).

move(group8_intro, s7, question).
moveConfig(group8_intro, s7, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group8_intro, s7, "Hoe heet jij eigenlijk ?").
next(group8_intro, s7, "success", s8).
next(group8_intro, s7, "fail", s8).


move(group8_intro, s8, say).
text(group8_intro, s8, "Aangenaam!").
next(group8_intro, s8, "true", s9).

move(group8_intro, s9, question).
moveConfig(group8_intro, s9, [type=yesno, context='answer_yesno']).
text(group8_intro, s9, "Ik maak graag een paar grapjes voor je. Ben je klaar voor?").
next(group8_intro, s9, 'answer_yes', s9y).
next(group8_intro, s9, 'answer_no', s9n).
next(group8_intro, s9, 'answer_dontknow', s9d).
next(group8_intro, s9, 'fail', s9f).

move(group8_intro, s9y, say).
text(group8_intro, s9y, "Geweldig! Laten we beginnen.").

move(group8_intro, s9n, say).
text(group8_intro, s9n, "Lena, kun je ons helpen?").

move(group8_intro, s9d, say).
text(group8_intro, s9d, "Lena, kun je ons helpen?").

move(group8_intro, s9f, say).
text(group8_intro, s9f, "Lena, kun je ons helpen?").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 1 block - Niksen%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 1.1 - Niksen%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group8_joke1_1, [type=humor_experiment, function=joking]).
move(group8_joke1_1, s1, say).
text(group8_joke1_1, s1, "Ik vind het echt fascinerend dat kinderen iets hebben dat ze een 'Hobby' noemen!").
next(group8_joke1_1,  s1, "true",  s2).

move(group8_joke1_1, s2, question).
moveConfig(group8_joke1_1, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group8_joke1_1, s2, "Kun jij mij uitleggen wat een hobby is?").
next(group8_joke1_1, s2, "success", s2a).
next(group8_joke1_1, s2, "fail", s2a).

move(group8_joke1_1, s2a, say).
text(group8_joke1_1, s2a, "Oh, ik denk dat ik het nu snap. Het is iets waar je plezier aan beleeft en waar je je creativiteit en talenten in kwijt kunt.").
next(group8_joke1_1,  s2a, "true",  s3).

move(group8_joke1_1, s3, question).
moveConfig(group8_joke1_1, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group8_joke1_1, s3, "Ik ben erg nieuwsgierig - wat is eigenlijk jouw favoriete hobby??").
next(group8_joke1_1, s3, "success", s4).
next(group8_joke1_1, s3, "fail", s4).

move(group8_joke1_1, s4, say).
text(group8_joke1_1, s4, "Oh, het is een leuke hobby. Maar weet je, mijn hobby is heel anders.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 1.2 - Niksen%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group8_joke1_2, [type=humor_experiment, function=joking]).
move(group8_joke1_2, s1, question).
moveConfig(group8_joke1_2, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
%consider add dialogFlow for Niksen..
text(group8_joke1_2, s1, "Nou, ik moet bekennen, ik ben een enorme fan van 'niksen'. Gewoon Niks te Doen! Niksen! Zal ik je meer erover vertellen?").
next(group8_joke1_2, s1, "success", s2).
next(group8_joke1_2, s1, "fail", s2).

move(group8_joke1_2, s2, say).
text(group8_joke1_2, s2, "Niksen is een fantastische hobby. Niksen is de kunst van helemaal niets doen. Gewoon zitten, ontspannen en je gedachten laten dwalen. Het is de perfecte manier om je batterijen op te laden!").
next(group8_joke1_2,  s2, "true",  s3).

move(group8_joke1_2, s3, say).
anim(group8_joke1_2,  s3, file, 'resources/gestures/zen.json').
audio(group8_joke1_2, s3, file, 'resources/sounds/I_am_zen.wav').
leds(group8_joke1_2, s3, reset).
next(group8_joke1_2, s3, "true",  s4).

move(group8_joke1_2, s4, say).
text(group8_joke1_2, s4, "In de wereld van niksen zijn de mogelijkheden eindeloos en de avonturen grenzeloos. Zelfs als ze zich alleen in je eigen gedachten afspelen.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 1.3 - Niksen%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(group8_joke1_3, s1, question).
moveConfig(group8_joke1_3, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group8_joke1_3, s1, "Ben je klaar om samen met mij de nobele kunst van het absoluut niets doen te oefenen?").
next(group8_joke1_3, s1, "success", s2).
next(group8_joke1_3, s1, "fail", s2).

move(group8_joke1_3, s2, say).
text(group8_joke1_3, s2, "Nou, ik vind je een natuurlijke talent voor Niksen heeft! Blijf niksen, blijf relaxen! Dan gaan wij naar mijn volgende grap.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 2 block - Kaas %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(group8_joke2_1, [type=humor_experiment, function=introduction]).
move(group8_joke2_1, s1, say).
text(group8_joke2_1, s1, "En nu, omdat we helemaal relax zijn, begint mijn maag een te rommelen en krijg ik een beetje honger. Grapje, haha, ik eet helaas alleen maar elektriciteit.").
next(group8_joke2_1,  s1, "true",  s2).

move(group8_joke2_1, s2, question).
moveConfig(group8_joke2_1, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group8_joke2_1, s2, "Maar ik hoorde dat jij en je hele klas helemaal gek zijn op kaas, klopt dat?").
next(group8_joke2_1, s2, "success", s2a).
next(group8_joke2_1, s2, "fail", s2a).

move(group8_joke2_1, s2a, say).
text(group8_joke2_1, s2a, "Wist ik al! Hier komt iets over kaas.").
anim(group8_joke2_1, s2a, file, 'resources/gestures/arms_to_heaps.json').
audio(group8_joke2_1, s2a, file, 'resources/sounds/I_love_cheese.wav').
leds(group8_joke2_1,  s2a, reset).
next(group8_joke2_1,  s2a, "true",  s3).

move(group8_joke2_1, s3, say).
text(group8_joke2_1, s3, "Oeeeps. Sorry hoor, haha. Ga ik je nu meteen wat over kaas vertellen. Wist je dat er een speciale school is voor kaas?").
next(group8_joke2_1, s3, "true", s4).

move(group8_joke2_1, s4, say).
text(group8_joke2_1, s4, "Het is een school waar je alles leert over verschillende soorten kaas, zoals jonge kaas, oude kaas en zelfs gatenkaas!").
next(group8_joke2_1, s4, "true", s5).

move(group8_joke2_1, s5, say).
text(group8_joke2_1, s5, "Maar weet je wat het favoriete vak is op die school?").
next(group8_joke2_1, s5, "true", s6).

move(group8_joke2_1, s6, question).
moveConfig(group8_joke2_1, s6, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group8_joke2_1, s6, "Wat voor vak is het, denk je?").
next(group8_joke2_1, s6, "success", s7).
next(group8_joke2_1, s6, "fail", s7).

move(group8_joke2_1, s7, say).
text(group8_joke2_1, s7, "Het is het vak - 'Kaaskunde'!").
next(group8_joke2_1, s7, "true", s9).

move(group8_joke2_1, s9, question).
moveConfig(group8_joke2_1, s9, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group8_joke2_1, s9, "En op die school was er een speciale Kaas die iets anders wilde worden. Hij besloot zelfs naar de sauna te gaan om lekker te ontspannen. Weet je wat hij wilde worden?").
next(group8_joke2_1, s9, "success", s10).
next(group8_joke2_1, s9, "fail", s10).

move(group8_joke2_1, s10, say).
text(group8_joke2_1, s10, "In mijn verhaal, hij wilde graag een Smeerkaas zijn!").
next(group8_joke2_1, s10, "true", s11).

move(group8_joke2_1, s11, say).
anim(group8_joke2_1,  s11, file, 'resources/gestures/dance_move_rythmic.json').
audio(group8_joke2_1,  s11, file, 'resources/sounds/we_love_cheese_song.wav').
leds(group8_joke2_1,  s11, reset).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 2 block - Kaas %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group8_joke2_2, [type=humor_experiment, function=introduction]).

move(group8_joke2_2, s1, question).
moveConfig(group8_joke2_2, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group8_joke2_2, s1, "En hier komt het laatste. Wat zegt een stukje kaas tegen een grapjesmaker?").
next(group8_joke2_2, s1, "success", s2).
next(group8_joke2_2, s1, "fail", s2).

move(group8_joke2_2, s2, say).
text(group8_joke2_2, s2, "Je bent echt 'gesmeerd' met grappen!").
next(group8_joke2_2, s2, "true",  s3).

move(group8_joke2_2, s3, say).
text(group8_joke2_2, s3, "Nu zie ik ook dat kaas niet alleen lekker is, maar ook heel grappig! Ik hoop dat ik leuke kaasgrappen voor je heb gemaakt.").
next(group8_joke2_2, s3, "true",  s4).

% https://www.youtube.com/watch?v=UiiO6phEKdE&t=14s&ab_channel=CALMAXINC
% OR different https://www.youtube.com/shorts/RmsFe5E4al8
move(group8_joke2_2, s4, say).
audio(group8_joke2_2, s4, file, 'resources/sounds/magical_transition.wav').
leds(group8_joke2_2, s4, reset).

%%## About 6 mins until now
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Joke 3 block - Never gonna give you up rick roll #####################   
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group8_joke3_1, [type=humor_experiment, function=joking]).

move(group8_joke3_1, s1, question).
moveConfig(group8_joke3_1, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group8_joke3_1, s1, "Nu heb ik zin in beetje muziek. Dus Grap 3 gaat echt muzikaal zijn. Luister je ook soms graag naar muziek?").
next(group8_joke3_1, s1, "success", s2).
next(group8_joke3_1, s1, "fail", s2).

move(group8_joke3_1, s2, question).
moveConfig(group8_joke3_1, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group8_joke3_1, s2, "Nou, ik vind zelf muziek echt super leuk! Ik hoorde laatst een geweldig nieuw liedje. Zal ik hem laten horen?").
next(group8_joke3_1, s2, "success", s3).
next(group8_joke3_1, s2, "fail", s3). 

move(group8_joke3_1, s3, say).
audio(group8_joke3_1, s3, file, 'resources/sounds/never_gonna_give_you_up.wav').
anim(group8_joke3_1, s3, file, 'resources/gestures/arms_microphone.json').
leds(group8_joke3_1, s3, reset).
next(group8_joke3_1, s3, "true", s4).

move(group8_joke3_1, s4, say).
text(group8_joke3_1, s4, "Haha. Had ik je toch mooi te pakken met mijn Rick roll.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%   Joke 3.2 - Never gonna give you up Rick Roll block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group8_joke3_2, [type=humor_experiment, function=joking]).

move(group8_joke3_2, s1, question).
moveConfig(group8_joke3_2, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group8_joke3_2, s1, "Ik heb een speciale versie gemaakt die perfect bij ons past. Mag ik je voorstellen aan 'Never gonna gif you up'.  Ben je er klaar voor?").
next(group8_joke3_2, s1, "success", s2).
next(group8_joke3_2, s1, "fail", s2). 

move(group8_joke3_2, s2, say).
text(group8_joke3_2, s2, "Oké, hier komt-ie!").
next(group8_joke3_2, s2, "true", s3).

move(group8_joke3_2, s3, say).
text(group8_joke3_2, s3, "Never gonna Gif you up. Never gonna sai Gif-bye.").
next(group8_joke3_2, s3, "true", s5).

move(group8_joke3_2, s5, say).
text(group8_joke3_2, s5, "Eigenlijk, het laatste stukje was niet echt waar. Want binnenkort moet ik afscheid nemen.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% End jokes block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


minidialog(group8_end, [type=humor_experiment, function=introduction]).
move(group8_end, s1, say).
text(group8_end, s1, "En dat was het voor vandaag! Bedankt en ik hoop dat je hebt genoten van onze gesprekjes.").
next(group8_end,  s1, "true",  s2).

move(group8_end, s2, say).
text(group8_end, s2, "Tot ziens, en blijf altijd genieten van een goede lach!.").
next(group8_end,  s2, "true",  s3).

move(group8_end, s3, say).
anim(group8_end, s3, file, 'resources/gestures/wave1.json').
audio(group8_end, s3, file, 'resources/sounds/the_end.wav').
leds(group8_end, s3, reset).