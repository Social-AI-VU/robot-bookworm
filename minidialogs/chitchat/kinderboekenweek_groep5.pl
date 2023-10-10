%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Classwide/Plenary activity for project kickoff during Kinderboekenweek for project%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 1 - class greeting]
%"Hallo lieve groep %group_level%!. Wat leuk dat ik jullie vandaag mag ontmoeten!”
%“Vorig jaar hebben jullie me waarschijnlijk naar de klassen van de oudere kinderen zien gaan.”
%“Misschien dachten jullie toen - wanneer komt hij naar onze klas?”
%… class reacts …
%%"Ik herinner me nog de vorige keer dat ik hier was. Ik werd hier verwelkomd om te leren hoe ik een ‘grappig vriendje’ kon zijn. We hebben toen zoveel plezier gehad!”
%“Ik stond hier op deze tafel bij de kinderen die vorig jaar in groep 5 zaten. ”
%“Weet iemand waar ze allemaal heen zijn gegaan?”
%… class reacts …
%“Precies! Ze zitten nu in groep 6!”
%“Dus nu heb ik het geluk dat ik jullie allemaal mag ontmoeten.”
%“Laat me mezelf even voorstellen.”
%“Weten jullie misschien hoe ik heet?”
% class reacts …

%"Ik ben Leo, dus, een robot uit de NAO familie". "Wat leuk om jullie te ontmoeten."
%[end Element 1 - greeting]

minidialog(bookworm_class_5_elm2, [type=classwide, function=greeting]).
move(bookworm_class_5_elm2, s1, say).
text(bookworm_class_5_elm2, s1, "Hallo liefe groep %group_level%! Wat leuk dat ik jullie vandaag mag ontmoeten!").
anim(bookworm_class_5_elm2, s1, file, 'resources/gestures/wave1.json').
next(bookworm_class_5_elm2, s1, "true",  s3).

move(bookworm_class_5_elm2, s3, say).
text(bookworm_class_5_elm2, s3, "Vorig jaar hebben jullie me waarschijnlijk naar de groepen van de oudere kinderen zien gaan! Misschien dachten jullie toen: wanneer komt hij naar onze groep?").
next(bookworm_class_5_elm2, s3, "true",  s4).

move(bookworm_class_5_elm2, s4, say).
text(bookworm_class_5_elm2, s4, "Ik herinner me nog de vorige keer dat ik hier was. Ik werd hier verwelkomd om te leren hoe ik een 'grappig vriendje' kon zijn. We hebben toen zoveel plezier gehad!").
next(bookworm_class_5_elm2, s3, "true",  s4).

move(bookworm_class_5_elm2, s4, say).
text(bookworm_class_5_elm2, s4, "k stond hier op deze tafel bij de kinderen die vorig jaar in groep 5 zaten. Weet iemand waar ze allemaal heen zijn gegaan?").
moveConfig(bookworm_class_5_elm2, s4, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s4, "resume", s5).

%“Precies! Ze zitten nu in groep 6!”

move(bookworm_class_7_elm1, s5, say).
text(bookworm_class_7_elm1, s5, "En weten jullie misschien wie ik ben?").
moveConfig(bookworm_class_7_elm1, s5, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_7_elm1, s5, "resume", s6).

%“Dus nu heb ik het geluk dat ik jullie allemaal mag ontmoeten.”

move(bookworm_class_7_elm1, s6, say).
text(bookworm_class_7_elm1, s6, "Klopt! Ik ben Leo, een robot uit de NAO familie.").
next(bookworm_class_7_elm1, s6, "true",  s7).

move(bookworm_class_7_elm1, s7, say).
text(bookworm_class_7_elm1, s7, "Vorig jaar kwam ik hier met Lena. En deze keer hebben we ook Mike die met ons meedoet. Mike en ik, hebben in het verleden zoveel avonturen samen beleefd. 
Ik ben erg blij dat hij vandaag bij ons is als we aan een nieuwe reis beginnen.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 2 - engaging with the teacher]
minidialog(bookworm_class_5_elm2, [type=classwide, function=teacher_greeting]).
move(bookworm_class_5_elm2, s1, say).
text(bookworm_class_5_elm2, s1, "En mag ik vragen of de leraar naar me toe komt om gedag te zeggen?").
next(bookworm_class_5_elm2, s1, "true",  s2).

move(bookworm_class_5_elm2, s2, say).
text(bookworm_class_5_elm2, s2, "End greeting.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 3 - interviewing the teacher]
minidialog(bookworm_class_5_elm3, [type=classwide, function=teacher_chat]).

move(bookworm_class_5_elm3, s1, question).
moveConfig(bookworm_class_5_elm3, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_5_elm3, s1, "Juffrouw Danique, mag ik een vraag stellen?").
next(bookworm_class_5_elm3, s1, "success", s2).
next(bookworm_class_5_elm3, s1, "fail", s2).

move(bookworm_class_5_elm3, s2, say).
anim(bookworm_class_5_elm3, s2, file, 'resources/gestures/one_finger_up.json').
leds(bookworm_class_5_elm3,  s2, reset).
next(bookworm_class_5_elm3, s2, "true",  s3).

move(bookworm_class_5_elm3, s3, question).
moveConfig(bookworm_class_5_elm3, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_5_elm3, s3, "Houd je van boeken lezen?").
next(bookworm_class_5_elm3, s3, "success", s4).
next(bookworm_class_5_elm3, s3, "fail", s4).

move(bookworm_class_5_elm3, s4, question).
moveConfig(bookworm_class_5_elm3, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_5_elm3, s4, "Houd je van boeken lezen?").
next(bookworm_class_5_elm3, s4, "success", s5).
next(bookworm_class_5_elm3, s4, "fail", s5).

move(bookworm_class_5_elm3, s5, say).
text(bookworm_class_5_elm3, s5, "End teacher interaction.").
%%%   [Element 4 - asking the class about reading preferences]

%%%   [Element 5 - personal story of Nao books reading]

%%%   [Element 6 - quiz about the book]
move(bookworm_class_5_elm6, s1, say).
text(bookworm_class_5_elm6, s1, "Bla bla krokodil met klok").
next(bookworm_class_5_elm6, s1, "true",  s2).

move(bookworm_class_5_elm6, s2, say).
text(bookworm_class_5_elm6, s2, "Weet je over welk boek ik het heb").
moveConfig(bookworm_class_5_elm6, s2, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(bookworm_class_5_elm6, s2, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(bookworm_class_5_elm6, s2, "correct", s3).
next(bookworm_class_5_elm6, s2, "incorrect", s2hint2).

move(bookworm_class_5_elm6, s2hint2, say).
text(bookworm_class_5_elm6, s2hint2, "Hint1").
moveConfig(bookworm_class_5_elm6, s2hint2, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(bookworm_class_5_elm6, s2hint2, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(bookworm_class_5_elm6, s2hint2, "correct", s3).
next(bookworm_class_5_elm6, s2hint2, "incorrect", s2hint3).

move(bookworm_class_5_elm6, s2hint3, say).
text(bookworm_class_5_elm6, s2hint3, "Hint2").
moveConfig(bookworm_class_5_elm6, s2hint3, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(bookworm_class_5_elm6, s2hint2, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(bookworm_class_5_elm6, s2hint3, "correct", s3).
next(bookworm_class_5_elm6, s2hint3, "incorrect", s3fail).

move(bookworm_class_5_elm6, s3, say).
text(bookworm_class_5_elm6, s3, "Ja Peter Pan!").
leds(bookworm_class_5_elm6, s3, reset).
next(bookworm_class_5_elm6, s3, "true",  s4).

move(bookworm_class_5_elm6, s3fail, say).
text(bookworm_class_5_elm6, s3fail, "Het is Peter Pan.").
leds(bookworm_class_5_elm6, s3fail, reset).
next(bookworm_class_5_elm6, s3fail, "true",  s4).

%%%   [Element 7 - conclusion]
