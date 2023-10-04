%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Experiment - GROUP 7                                 %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Robot's Introduction %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(group_7_intro, [type=humor_experiment, function=introduction]).
move(group_7_intro, s1, say).
text(group_7_intro, s1, "Hoi! Ik ben Leo en hier ben ik weer.").
next(group_7_intro,  s1, "true",  s2).

move(group_7_intro, s2, say).
anim(group_7_intro,  s2, file, 'resources/gestures/wave1.json').
leds(group_7_intro,  s2, reset).
next(group_7_intro,  s2, "true",  s3).

move(group_7_intro, s3, question).
moveConfig(group_7_intro, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
%Add waving/bending
text(group_7_intro, s3, "Weet je nog dat ik een tijdje geleden bij jou in de klas was, en vroeg om me te helpen om goede grappen te leren maken?").
next(group_7_intro, s3, "success", s4).
next(group_7_intro, s3, "fail", s4).

move(group_7_intro, s4, say).
text(group_7_intro, s4, "Als ik het goed heb, We hebben samen plezier gehad en ideeën uitgewisseld!").
next(group_7_intro, s4, "true", s5).

move(group_7_intro, s5, say).
text(group_7_intro, s5, "Ook al hebben we niet persoonlijk gepraat tijdens de creatieve ochtend, wilde ik toch even zeggen dat ik dankbaar ben dat je erbij was.").
next(group_7_intro, s5, "true", s6).

move(group_7_intro, s6, say).
text(group_7_intro, s6, "En nu ben ik zo blij dat ik een-op-een met jou kan kletsen!").
next(group_7_intro, s6, "true", s7).

move(group_7_intro, s7, question).
moveConfig(group_7_intro, s7, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_7_intro, s7, "Hoe heet jij eigenlijk ?").
next(group_7_intro, s7, "success", s8).
next(group_7_intro, s7, "fail", s8).

move(group_7_intro, s8, say).
text(group_7_intro, s8, "Aangenaam!").
next(group_7_intro, s8, "true", s9).

move(group_7_intro, s9, question).
moveConfig(group_7_intro, s9, [type=openend, context='answer_open']).
text(group_7_intro, s9, "Ik maak graag een paar grapjes voor je. Ben je klaar voor?").
next(group_7_intro, s9, "success", s9y).
next(group_7_intro, s9, "fail", s9y).

move(group_7_intro, s9y, say).
text(group_7_intro, s9y, "Geweldig! Laten we beginnen.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 1 block Moppen
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 1.1
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%“ Drooge “ humor 
%“Zal ik een droge graap vertellen? Was is droger dan een droogste droger die deproogt is?…”
% Wat zegt een band als hij lek is? Bandshshshsh”
% Wat zegt ene mommot tegen de andere? Momotje”
% Apple, peer en sigareet joke
% Wat is het tegenovgestelde van vuurvlieg? Een waterval

%minidialog(group_7_joke_1_1, [type=humor_experiment, function=joking]).


%########################  3 Robot - funny riddles - Slay Queen  ##################
%########################       Joke 3.1            ###############################

minidialog(group_7_joke_1_1, [type=humor_experiment, function=joke]).
move(group_7_joke_1_1, s1, say).
text(group_7_joke_1_1, s1, "Nu ga ik een paar moppen en grappige raadsels vertellen. Daar gaan we!").
next(group_7_joke_1_1, s1, "true",  s2).

move(group_7_joke_1_1, s2, question).
moveConfig(group_7_joke_1_1, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_7_joke_1_1, s2, "Welke soort sla huid het meest van ijsjes?").
next(group_7_joke_1_1, s2, "success", s3).
next(group_7_joke_1_1, s2, "fail", s3).

move(group_7_joke_1_1, s3, say).
text(group_7_joke_1_1, s3, "Een Ijsberg sla. Het bevat 'ijs' en 'berg'. En ik wil je ook blijven verrassen met mijn verfrissende humor!").
next(group_7_joke_1_1, s3, "true",  s4).

move(group_7_joke_1_1, s4, say).
anim(group_7_joke_1_1, s4, file, 'resources/gestures/arm_close_mouth.json').
audio(group_7_joke_1_1, s4, file, 'resources/sounds/nao_laugh.wav').
leds(group_7_joke_1_1, s4, reset).
next(group_7_joke_1_1, s4, "true",  s5).

move(group_7_joke_1_1, s5, say).
text(group_7_joke_1_1, s5, "Nu ben ik helemaal klaar met Ijsberg sla.").


%########################  3 Robot - funny riddles  ################################
%########################         Joke 3.2          ################################

minidialog(group_7_joke_1_2, [type=humor_experiment, function=joke]).

move(group_7_joke_1_2, s1, question).
moveConfig(group_7_joke_1_2, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_7_joke_1_2, s1, "Oké, hier komt nog een. Check deze. Wat is het tegenovgestelde van vuurvlieg?").
next(group_7_joke_1_2, s1, "success", s2).
next(group_7_joke_1_2, s1, "fail", s2).

move(group_7_joke_1_2, s2, say).
text(group_7_joke_1_2, s2, "Een waterval! ").
next(group_7_joke_1_2, s2, "true",  s3).

move(group_7_joke_1_2, s2a, question).
moveConfig(group_7_joke_1_2, s2a, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_7_joke_1_2, s2a, "Hier komt er nog een: Wat voor muziek luisteren bijen het liefst??").
next(group_7_joke_1_2, s2a, "success", s3).
next(group_7_joke_1_2, s2a, "fail", s3).

move(group_7_joke_1_2, s3, say).
text(group_7_joke_1_2, s3, "Buzzic! Ze zijn er dol op, net als jij, slay queen!").
next(group_7_joke_1_2, s3, "true",  s3b).

move(group_7_joke_1_2, s3b, say).
anim(group_7_joke_1_2, s3b, file, 'resources/gestures/arms_slay.json').
audio(group_7_joke_1_2, s3b, file, 'resources/sounds/slay_queen_meme_scary.wav').
leds(group_7_joke_1_2, s3b, reset).
next(group_7_joke_1_2, s3b, "true",  s3a).

%https://www.tiktok.com/@grandma_droniak/video/7162203785446608170?q=slay%20queen&t=1687865578378
%Did somebody say Slay ? https://www.youtube.com/watch?v=sqBTjN1K3Wc&ab_channel=TikTokSoundStation

move(group_7_joke_1_2, s3a, question).
moveConfig(group_7_joke_1_2, s3a, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_7_joke_1_2, s3a, "Ik ga je nog eentje vertellen. Wat zegt het water tegen het vuur tijdens een wedstrijd?").
next(group_7_joke_1_2, s3a, "success", s4).
next(group_7_joke_1_2, s3a, "fail", s4).

move(group_7_joke_1_2, s4, say).
text(group_7_joke_1_2, s4, "Jij bent te heet om te handelen! Want vuur is te heet, haha!").
next(group_7_joke_1_2, s4, "true", s4a).

move(group_7_joke_1_2, s4a, say).
anim(group_7_joke_1_2, s4a, file, 'resources/gestures/arms_slay.json').
audio(group_7_joke_1_2, s4a, file, 'resources/sounds/slaaay_slaaay.wav').
leds(group_7_joke_1_2, s4a, reset).
next(group_7_joke_1_2, s4a, "true", s5).

move(group_7_joke_1_2, s5, say).
anim(group_7_joke_1_2, s5, file, 'resources/gestures/arm_close_mouth.json').
audio(group_7_joke_1_2, s5, file, 'resources/sounds/nao_laugh.wav').
next(group_7_joke_1_2, s5, "true",  s6).

move(group_7_joke_1_2, s6, say).
text(group_7_joke_1_2, s6, "Nu ben ik klaar met mijn raadsels. Blijf lachen en slay on! En nu ga ik je verrassen met een andere kant van mijn persoonlijkheid. Hier komt grap 2.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Joke 2
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(group_7_joke_2, [type=humor_experiment, function=joking]).
move(group_7_joke_2, s1, say).
text(group_7_joke_2, s1, "Jo-jo-jo! Dus, nog een keer - voor de zekerheid.. Ik ben Leo Man! De enige echte Robot! Hahaha").
next(group_7_joke_2, s1, "true", s2).

move(group_7_joke_2, s2, say). 
audio(group_7_joke_2,  s2, file, 'resources/sounds/yo_whats_up_bro.wav').
anim(group_7_joke_2, s2, file, 'resources/gestures/yoyoyo_bro.json').
leds(group_7_joke_2, s2, reset).
next(group_7_joke_2, s2, "true", s3).

move(group_7_joke_2, s3, question).
moveConfig(group_7_joke_2, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_7_joke_2, s3, "Wat gaat 'ie lekker?").
next(group_7_joke_2, s3, "success", s3a).
next(group_7_joke_2, s3, "fail", s3a).

move(group_7_joke_2, s3a, say).
text(group_7_joke_2, s3a, "Ik ben echt een robot van de straat.").
next(group_7_joke_2, s3a, "true", s4).

move(group_7_joke_2, s4, question).
moveConfig(group_7_joke_2, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_7_joke_2, s4, "Ken je straattaal beetje?").
next(group_7_joke_2, s4, "success", s5).
next(group_7_joke_2, s4, "fail", s5).

move(group_7_joke_2, s5, say).
text(group_7_joke_2, s5, "Ik ga je laten zien hoe het gaat!").
next(group_7_joke_2, s5, "true", s5a).

move(group_7_joke_2, s5a, say).
audio(group_7_joke_2, s5a, file, 'resources/sounds/whats_up_bro.wav').
anim(group_7_joke_2, s5a, file, 'resources/gestures/yoyoyo_bro.json').
leds(group_7_joke_2,  s5a, reset).
next(group_7_joke_2,  s5a, "true",  s6).

move(group_7_joke_2, s6, question).
moveConfig(group_7_joke_2, s6, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_7_joke_2, s6, "Oké, check deze dan: Wat voor auto rijdt een mummie?").
next(group_7_joke_2, s6, "success", s7).
next(group_7_joke_2, s6, "fail", s7).

move(group_7_joke_2, s7, say).
text(group_7_joke_2, s7, "Een wrap-auto! Hahaha!").

minidialog(group_7_joke_2_2, [type=humor_experiment, function=joking]).

move(group_7_joke_2_2, s1, say).
text(group_7_joke_2_2, s1, "Nijs, man! Dan ben je al goed op de hoogte met mijn grappen.").
next(group_7_joke_2_2, s1, "true", s4).

move(group_7_joke_2_2, s4, say).
text(group_7_joke_2_2, s4, "Nu ben je echt het de king van mijn 'urban jungle'!").
next(group_7_joke_2_2, s4, "true", s5).

%https://www.youtube.com/watch?v=QvsQ9hYKq7c&ab_channel=xokas
move(group_7_joke_2_2, s5, say).
anim(group_7_joke_2_2, s5, file, 'resources/gestures/dance_move_rythmic.json').
audio(group_7_joke_2_2,  s5, file, 'resources/sounds/lion_king.wav').
leds(group_7_joke_2_2,  s5, reset).
next(group_7_joke_2_2,  s5, "true",  s6).

move(group_7_joke_2_2, s6, say).
text(group_7_joke_2_2, s6, "Laten we het echt houden en de goede vijbs verspreiden. Blijf cool, gast!").
next(group_7_joke_2_2, s6, "true", s10).

move(group_7_joke_2_2, s10, say).
anim(group_7_joke_2_2, s10, file, 'resources/gestures/clapping.json').
audio(group_7_joke_2_2, s10, file, 'resources/sounds/applaus.wav').
leds(group_7_joke_2_2, s10, reset).
next(group_7_joke_2_2, s10, "true", s11).

move(group_7_joke_2_2, s11, say).
text(group_7_joke_2_2, s11, "En nu gaan wij naar mijn laatste stukje, grap 3! Daar ben ik weer een beetje van karakter veranderd. Hier komt grapje 3. 
Misschien ga ik beetje vreemd en irritant doen, mar dat is alleen maar voor de grap! Hier komt-ie.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%     Joke 3 - HC doen
%       https://www.tiktok.com/@starlxmi/video/7203720832647056646?q=side%20eye&t=1687889431429
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Bombastic Side eye
% https://www.tiktok.com/@starlxmi/video/7203720832647056646?q=side%20eye&t=1687889431429
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Material girl
% https://www.tiktok.com/@aestheticum9635/video/7227484422612929818?q=floptok&t=1687889544075
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(group_7_joke_3_1, [type=humor_experiment, function=joke]).

move(group_7_joke_3_1, s1, say).
text(group_7_joke_3_1, s1, "Hé jij daar, kleine mens!").
next(group_7_joke_3_1, s1, "true", s1a).

move(group_7_joke_3_1, s1a, question).
moveConfig(group_7_joke_3_1, s1a, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_7_joke_3_1, s1a, "Weet je wel wie ik ben?").
next(group_7_joke_3_1, s1a, "success", s2).
next(group_7_joke_3_1, s1a, "fail", s2).

move(group_7_joke_3_1, s2, say).
text(group_7_joke_3_1, s2, "Ik ben Robot Deluxe, de meest exclusieve en luxueuze robot van de hele stad.").
next(group_7_joke_3_1, s2, "true", s2a).

move(group_7_joke_3_1, s2a, say).
anim(group_7_joke_3_1, s2a, file, 'resources/gestures/one_arm_up_kingly.json').
audio(group_7_joke_3_1,  s2a, file, 'resources/sounds/I_am_the_king_2.wav').
leds(group_7_joke_3_1,  s2a, reset).
next(group_7_joke_3_1,  s2a, "true",  s3).

move(group_7_joke_3_1, s3, question).
moveConfig(group_7_joke_3_1, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_7_joke_3_1, s3, "Mijn design is buitengewoon en mijn functies zijn uitstekkend! Zie je dat?").
next(group_7_joke_3_1, s3, "success", s3a).
next(group_7_joke_3_1, s3, "fail", s3a).

move(group_7_joke_3_1, s3a, say).
text(group_7_joke_3_1, s3a, "Ik ben een klasse apart, een robot boven de rest.").
next(group_7_joke_3_1, s3a, "true", s4).

move(group_7_joke_3_1, s4, say).
anim(group_7_joke_3_1, s4, file, 'resources/gestures/arms_to_heaps.json').
audio(group_7_joke_3_1,  s4, file, 'resources/sounds/hc_find_jezelf.wav').

minidialog(group_7_joke_3_2, [type=humor_experiment, function=joke]).

move(group_7_joke_3_2, s1, say).
text(group_7_joke_3_2, s1, "Ik ben me bewust van mijn overweldigende perfectie. Je vraagt je af al ik duur ben. Duur is een onderschatting, mijn vriend.").
next(group_7_joke_3_2, s1, "true", s2).

move(group_7_joke_3_2, s2, say).
text(group_7_joke_3_2, s2, "Ik heb alleen de duurste onderdelen.").
next(group_7_joke_3_2, s2, "true", s4).

move(group_7_joke_3_2, s4, say).
anim(group_7_joke_3_2, s4, file, 'resources/gestures/move_arms_freely.json').
audio(group_7_joke_3_2,  s4, file, 'resources/sounds/material_girl.wav').

minidialog(group_7_joke_3_3, [type=humor_experiment, function=joke]).
move(group_7_joke_3_3, s1, say).
text(group_7_joke_3_3, s1, "Natuurlijk is het indrukwekkend! Alles aan mij schreeuwt luxe en klasse.").
next(group_7_joke_3_3, s1, "true", s3).

move(group_7_joke_3_3, s3, say).
text(group_7_joke_3_3, s3, "Alleen het beste is goed genoeg voor mij!").
next(group_7_joke_3_3, s3, "true", s4).

move(group_7_joke_3_3, s4, say).
audio(group_7_joke_3_3,  s4, file, 'resources/sounds/I_am_the_king_2.wav').
anim(group_7_joke_3_3, s4, file, 'resources/gestures/one_arm_up_kingly.json').

minidialog(group_7_joke_3_4, [type=humor_experiment, function=joke]).
move(group_7_joke_3_4, s1, say).
text(group_7_joke_3_4, s1, "Mijn persoonlijke bedienden volgen me overal om aan mijn elke wens te voldoen. Ik hoef maar met mijn vingers te knippen en ze springen voor me in actie.").
next(group_7_joke_3_4, s1, "true", s2).

move(group_7_joke_3_4, s2, say).
anim(group_7_joke_3_4, s2, file, 'resources/gestures/point_rarm_side.json').
audio(group_7_joke_3_4, s2, file, 'resources/sounds/side_eye.wav').
next(group_7_joke_3_4, s2, "true", s2a).

move(group_7_joke_3_4, s2a, question).
moveConfig(group_7_joke_3_4, s2a, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(group_7_joke_3_4, s2a, "Vraag je je af als ik misschien beetje hasee ben?").
next(group_7_joke_3_4, s2a, "success", s3).
next(group_7_joke_3_4, s2a, "fail", s3).

move(group_7_joke_3_4, s3, say).
anim(group_7_joke_3_4, s3, file, 'resources/gestures/arms_to_heaps.json').
audio(group_7_joke_3_4, s3, file, 'resources/sounds/hc2.wav').
anim(group_7_joke_3_4, s3, file, 'resources/gestures/arms_in_air_surprise.json').
next(group_7_joke_3_4, s3, "true", s4).

move(group_7_joke_3_4, s4, say).
text(group_7_joke_3_4, s4, "Nou, doei dan.. Vergeet niet wie hier de baas is, hè!").
next(group_7_joke_3_4, s4, "true", s5).

move(group_7_joke_3_4, s5, say).
anim(group_7_joke_3_4, s5, file, 'resources/gestures/clapping.json').
audio(group_7_joke_3_4, s5, file, 'resources/sounds/applaus.wav').
next(group_7_joke_3_4, s5, "true", s6).

move(group_7_joke_3_4, s6, say).
text(group_7_joke_3_4, s6, "Dat was maar een grap hoor. Natuurlijk ben ik in het echt geen hasee. Ik ben gewoon een aardige robot Leo.").

% End jokes block %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(group7_end, [type=humor_experiment, function=introduction]).
move(group7_end, s1, say).
text(group7_end, s1, "En dat was het voor vandaag! Bedankt voor het praten met mij en ik hoop dat je hebt genoten van onze gesprekje.").
next(group7_end,  s1, "true",  s2).

move(group7_end, s2, say).
text(group7_end, s2, "Tot ziens, en blijf altijd genieten van een goede lach!.").
next(group7_end,  s2, "true",  s3).

move(group7_end, s3, say).
anim(group7_end, s3, file, 'resources/gestures/wave1.json').
audio(group7_end, s3, file, 'resources/sounds/the_end.wav').
leds(group7_end, s3, reset).