%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Classwide/Plenary activity for project kickoff during Kinderboekenweek for project%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 1 - class greeting]
minidialog(bookworm_class_elm1, [type=classwide, function=greeting]).
move(bookworm_class_elm1, s1, say).
text(bookworm_class_elm1, s1, "Hallo lieve groep XXX . Wat leuk dat ik jullie vandaag mag ontmoeten!").
next(bookworm_class_elm1, s1, "true",  s2).

move(bookworm_class_elm1, s2, say).
anim(bookworm_class_elm1, s2, file, 'resources/gestures/wave1.json').
leds(humor_creation_demo,  s2, reset).
next(bookworm_class_elm1, s2, "true",  s3).

move(bookworm_class_elm1, s3, question).
moveConfig(bookworm_class_elm1, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_elm1, s3, "Vorig jaar hebben wij TBC.").
next(bookworm_class_elm1, s3, "success", s4).
next(bookworm_class_elm1, s3, "fail", s4).

move(bookworm_class_elm1, s3, say).
text(bookworm_class_elm1, s3, "End greeting.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 2 - engaging with the teacher]
minidialog(bookworm_class_elm2, [type=classwide, function=teacher_greeting]).
move(bookworm_class_elm2, s1, say).
text(bookworm_class_elm2, s1, "En mag ik vragen of de leraar naar me toe komt om gedag te zeggen?").
next(bookworm_class_elm2, s1, "true",  s2).

move(bookworm_class_elm2, s2, say).
text(bookworm_class_elm2, s2, "End greeting.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 3 - interviewing the teacher]
minidialog(bookworm_class_elm3, [type=classwide, function=teacher_chat]).

move(bookworm_class_elm3, s1, question).
moveConfig(bookworm_class_elm3, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_elm3, s1, "Juffrouw Danique, mag ik een vraag stellen?").
next(bookworm_class_elm3, s1, "success", s2).
next(bookworm_class_elm3, s1, "fail", s2).

move(bookworm_class_elm3, s2, say).
anim(bookworm_class_elm3, s2, file, 'resources/gestures/one_finger_up.json').
leds(bookworm_class_elm3,  s2, reset).
next(bookworm_class_elm3, s2, "true",  s3).

move(bookworm_class_elm3, s3, question).
moveConfig(bookworm_class_elm3, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_elm3, s3, "Houd je van boeken lezen?").
next(bookworm_class_elm3, s3, "success", s4).
next(bookworm_class_elm3, s3, "fail", s4).

move(bookworm_class_elm3, s4, question).
moveConfig(bookworm_class_elm3, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_elm3, s4, "Houd je van boeken lezen?").
next(bookworm_class_elm3, s4, "success", s5).
next(bookworm_class_elm3, s4, "fail", s5).

move(bookworm_class_elm3, s5, say).
text(bookworm_class_elm3, s5, "End teacher interaction.").
%%%   [Element 4 - asking the class about reading preferences]

%%%   [Element 5 - personal story of Nao books reading]
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 5 - personal story of how Nao became a booksworm.]
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% “Mag ik nu vertellen waarom ik hier ben?”
% … klas reageert..
% “Lang geleden woonde ik in de schitterende tech stad Technodam.”
%“Ik kon dansen, zingen, grappen maken - en zelfs elektronische koekjes bakken. Maar ik las nooit boeken.”
%“Ik zei altijd: 'Waarom lezen als je kunt downloaden? Of computerspelletjes spelen!'”
%“Ik geloofde dat boeken gewoon 'een stel saaie pagina's waren'.”
%“En bovendien was ik gewoon niet echt goed in lezen. Ik vond dat gewoon lastig.”
%“Totdat ik op een dag had afgesproken in de bibliotheek met Siri, mijn kletsende tablet vriendin.”
%“Zie hield wel van boeken.”5
%“Maar in plaats van te lezen, liet ik mijn moonwalk dansmoves aan Siri zien.”
%“Het ging een beetje mis. Ik struikelde over mijn eigen voeten en landde boven op een oud, stoffig boek met een versleten leren kaft”
%“Anders dan de strakke en glanzende e-boeken, was dit boek tastbaar, met pagina's om om te slaan.”
%“Het boek ging open en het voelde alsof ik door een magische deur naar een betoverende wereld ging. Kun je je voorstellen? Een robot zoals ik, verdiept in een boek!”
%“In het begin las ik langzaam.”
%“De letters wilden me niet helpen en vormden moeilijk woorden.”
%“Maar naarmate ik verder las, werden de letters vriendelijker.”
%“En de woorden toonden piraten, feeën en een krokodil die een wekker had ingeslikt
%En ik las en las totdat Siri me aanraakte en zei: 'Leo, het is nacht'. Je hebt de hele dag gelezen! We moeten onze batterijen opladen. Waarom komen we morgen terug en lezen dan verder!'"
%“En sinds die dag kon ik niet wachten om weer naar de bibliotheek te gaan.
%"En weet je wat? Sinds ik ben begonnen met het lezen van boeken, vond Siri me ook veel leuker en knapper. 
%"En geloof het of niet, mijn grappen zijn nu veel beter geworden!"
move(bookworm_class_7_elm5, s1, say).
text(bookworm_class_7_elm5, s1, "Mag ik nu vertellen waarom ik hier ben?").
next(bookworm_class_7_elm5, s1, "true", s2).

move(bookworm_class_7_elm5, s2, listen).  % Assuming we want to "listen" to the classroom reaction
next(bookworm_class_7_elm5, s2, "true", s3).

move(bookworm_class_7_elm5, s3, say).
text(bookworm_class_7_elm5, s3, "Lang geleden woonde ik in de schitterende tech stad Technodam.").
next(bookworm_class_7_elm5, s3, "true", s4).

move(bookworm_class_7_elm5, s4, say).
text(bookworm_class_7_elm5, s4, "Ik kon dansen, zingen, grappen maken - en zelfs elektronische koekjes bakken. Maar ik las nooit boeken.").
next(bookworm_class_7_elm5, s4, "true", s5).

move(bookworm_class_7_elm5, s5, say).
text(bookworm_class_7_elm5, s5, "Ik zei altijd: 'Waarom lezen als je kunt downloaden? Of computerspelletjes spelen!'").
next(bookworm_class_7_elm5, s5, "true", s6).

move(bookworm_class_7_elm5, s6, say).
text(bookworm_class_7_elm5, s6, "Ik geloofde dat boeken gewoon 'een stel saaie pagina's waren'.").
next(bookworm_class_7_elm5, s6, "true", s7).

move(bookworm_class_7_elm5, s7, say).
text(story_reading, s7, "En bovendien was ik gewoon niet echt goed in lezen. Ik vond dat gewoon lastig.").
next(story_reading, s7, "true", s8).

move(bookworm_class_7_elm5, s8, say).
text(bookworm_class_7_elm5, s8, "Totdat ik op een dag had afgesproken in de bibliotheek met Siri, mijn kletsende tablet vriendin.").
next(bookworm_class_7_elm5, s8, "true", s9).

% ... And so on for each line of the story, until the end.

move(bookworm_class_7_elm5, s20, say).
text(bookworm_class_7_elm5, s20, "En geloof het of niet, mijn grappen zijn nu veel beter geworden!").
next(bookworm_class_7_elm5, s20, "true", sY).

%%%   [Element 6 - quiz about the book]
move(bookworm_class_elm6, s1, say).
text(bookworm_class_elm6, s1, "Bla bla krokodil met klok").
next(bookworm_class_elm6, s1, "true",  s2).

move(bookworm_class_elm6, s2, say).
text(bookworm_class_elm6, s2, "Weet je over welk boek ik het heb").
moveConfig(bookworm_class_elm6, s2, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(bookworm_class_elm6, s2, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(bookworm_class_elm6, s2, "correct", s3).
next(bookworm_class_elm6, s2, "incorrect", s2hint2).

move(bookworm_class_elm6, s2hint2, say).
text(bookworm_class_elm6, s2hint2, "Hint1").
moveConfig(bookworm_class_elm6, s2hint2, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(bookworm_class_elm6, s2hint2, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(bookworm_class_elm6, s2hint2, "correct", s3).
next(bookworm_class_elm6, s2hint2, "incorrect", s2hint3).

move(bookworm_class_elm6, s2hint3, say).
text(bookworm_class_elm6, s2hint3, "Hint2").
moveConfig(bookworm_class_elm6, s2hint3, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(bookworm_class_elm6, s2hint2, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(bookworm_class_elm6, s2hint3, "correct", s3).
next(bookworm_class_elm6, s2hint3, "incorrect", s3fail).

move(bookworm_class_elm6, s3, say).
text(bookworm_class_elm6, s3, "Ja Peter Pan!").
leds(bookworm_class_elm6, s3, reset).
next(bookworm_class_elm6, s3, "true",  s4).

move(bookworm_class_elm6, s3fail, say).
text(bookworm_class_elm6, s3fail, "Het is Peter Pan.").
leds(bookworm_class_elm6, s3fail, reset).
next(bookworm_class_elm6, s3fail, "true",  s4).

%%%   [Element 7 - conclusion]
