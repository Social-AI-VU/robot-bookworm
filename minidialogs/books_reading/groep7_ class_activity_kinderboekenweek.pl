%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Classwide/Plenary activity for project kickoff during Kinderboekenweek for project%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 1 - class greeting]
minidialog(bookworm_class_7_elm1, [type=classwide, function=greeting]).
move(bookworm_class_7_elm1, s1, say).
text(bookworm_class_7_elm1, s1, "Hallo liefe groep 7! Wat leuk om al die bekende gezichten weer te zien.").
next(bookworm_class_7_elm1, s1, "true",  s2).

move(bookworm_class_7_elm1, s2, say).
anim(bookworm_class_7_elm1, s2, file, 'resources/gestures/wave1.json').
leds(bookworm_class_7_elm1,  s2, reset).
next(bookworm_class_7_elm1, s2, "true",  s3).

move(bookworm_class_7_elm1, s3, say).
text(bookworm_class_7_elm1, s3, "Jullie zijn allemaal zo veel gegroeid sinds de laatste keer dat ik jullie zag!").
next(bookworm_class_7_elm1, s3, "true",  s4).

move(bookworm_class_7_elm1, s4, question).
moveConfig(bookworm_class_7_elm1, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_7_elm1, s4, "Herinneren jullie nog hoe ik vorige jaar van jullie leerde hoe kan ik een leuke en grappige vriendje worden?").
next(bookworm_class_7_elm1, s4, "success", s5).
next(bookworm_class_7_elm1, s4, "fail", s5).

move(bookworm_class_7_elm1, s5, question).
moveConfig(bookworm_class_7_elm1, s5, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_7_elm1, s5, "En weten jullie nog wier ik ben?").
next(bookworm_class_7_elm1, s5, "success", s6).
next(bookworm_class_7_elm1, s5, "fail", s6).

move(bookworm_class_7_elm1, s6, say).
text(bookworm_class_7_elm1, s6, "Klopt! Ik ben Leo, een robot uit de NAO familie.").
next(bookworm_class_7_elm1, s6, "true",  s7).

move(bookworm_class_7_elm1, s7, say).
text(bookworm_class_7_elm1, s7, "Last year I came here with Lena, and this time we also have Mike to join us. Mike and I had so many adventures together in the past, 
I am very glad he is here with us today when we start a new journey.")
%Point towards Mike?

%% Mike takes over here

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 2 - engaging with the teacher]
minidialog(bookworm_class_7_elm2, [type=classwide, function=teacher_greeting]).

move(bookworm_class_7_elm2, s1, question).
moveConfig(bookworm_class_7_elm2, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_7_elm2, s1, "Ik zou ook heel graag jullie nieuwe lerares willen ontmoeten. Hoe heet zij?").
next(bookworm_class_7_elm2, s1, "success", s2).
next(bookworm_class_7_elm2, s1, "fail", s2).

move(bookworm_class_7_elm2, s2 say).
text(bookworm_class_7_elm2, s2, "En mag ik vragen of juf Danique naar me toe komt om even te kletsen?").
next(bookworm_class_7_elm2, s2, "true",  s3).

move(bookworm_class_7_elm2, s3 say).
text(bookworm_class_7_elm2, s3, "Hallo! Leuk om te ontmoeten!").
next(bookworm_class_7_elm2, s3, "true",  s4).

move(bookworm_class_7_elm2, s4, say).
anim(bookworm_class_7_elm2, s4, file, 'resources/gestures/wave1.json').
leds(bookworm_class_7_elm2, s4, reset).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 3 - interviewing the teacher]
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(bookworm_class_7_elm3, [type=classwide, function=teacher_chat]).

move(bookworm_class_7_elm3, s1, question).
moveConfig(bookworm_class_7_elm3, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_7_elm3, s1, "Juf Danique, mag ik een vraag stellen?").
next(bookworm_class_7_elm3, s1, "success", s2).
next(bookworm_class_7_elm3, s1, "fail", s2).

move(bookworm_class_7_elm3, s2, say).
anim(bookworm_class_7_elm3, s2, file, 'resources/gestures/one_finger_up.json').
leds(bookworm_class_7_elm3, s2, reset).
next(bookworm_class_7_elm3, s2, "true",  s3).

move(bookworm_class_7_elm3, s3, question).
moveConfig(bookworm_class_7_elm3, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_7_elm3, s3, "Houd je van boeken lezen?").
next(bookworm_class_7_elm3, s3, "success", s4).
next(bookworm_class_7_elm3, s3, "fail", s4).

move(bookworm_class_7_elm3, s4, question).
moveConfig(bookworm_class_7_elm3, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_7_elm3, s4, "Goed om te weten. En wat was jouw favoriete boek toen je en kindje was?").
next(bookworm_class_7_elm3, s4, "success", s5).
next(bookworm_class_7_elm3, s4, "fail", s5).

move(bookworm_class_7_elm3, s5, question).
moveConfig(bookworm_class_7_elm3, s5, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_7_elm3, s5, "Waar ging het over?").
next(bookworm_class_7_elm3, s4, "success", s5).
next(bookworm_class_7_elm3, s4, "fail", s5).

move(bookworm_class_7_elm3, s5, say).
text(bookworm_class_7_elm3, s5, "Dat klinkt als een heel interessant boek!” Bedankt voor het delen!").
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 4 - asking the class about reading preferences]
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 5 - personal story of how Nao became a booksworm.]
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%%%   [Element 6 - quiz about the book]
move(bookworm_class_7_elm6, s1, say).
text(bookworm_class_7_elm6, s1, "Bla bla krokodil met klok").
next(bookworm_class_7_elm6, s1, "true",  s2).

move(bookworm_class_7_elm6, s2, say).
text(bookworm_class_7_elm6, s2, "Weet je over welk boek ik het heb").
moveConfig(bookworm_class_7_elm6, s2, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(bookworm_class_7_elm6, s2, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(bookworm_class_7_elm6, s2, "correct", s3).
next(bookworm_class_7_elm6, s2, "incorrect", s2hint2).

move(bookworm_class_7_elm6, s2hint2, say).
text(bookworm_class_7_elm6, s2hint2, "Hint1").
moveConfig(bookworm_class_7_elm6, s2hint2, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(bookworm_class_7_elm6, s2hint2, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(bookworm_class_7_elm6, s2hint2, "correct", s3).
next(bookworm_class_7_elm6, s2hint2, "incorrect", s2hint3).

move(bookworm_class_7_elm6, s2hint3, say).
text(bookworm_class_7_elm6, s2hint3, "Hint2").
moveConfig(bookworm_class_7_elm6, s2hint3, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(bookworm_class_7_elm6, s2hint2, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(bookworm_class_7_elm6, s2hint3, "correct", s3).
next(bookworm_class_7_elm6, s2hint3, "incorrect", s3fail).

move(bookworm_class_7_elm6, s3, say).
text(bookworm_class_7_elm6, s3, "Ja Peter Pan!").
leds(bookworm_class_7_elm6, s3, reset).
next(bookworm_class_7_elm6, s3, "true",  s4).

move(bookworm_class_7_elm6, s3fail, say).
text(bookworm_class_7_elm6, s3fail, "Het is Peter Pan.").
leds(bookworm_class_7_elm6, s3fail, reset).
next(bookworm_class_7_elm6, s3fail, "true",  s4).

%%%   [Element 7 - conclusion]
