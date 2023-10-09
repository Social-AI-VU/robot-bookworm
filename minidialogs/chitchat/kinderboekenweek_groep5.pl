%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Classwide/Plenary activity for project kickoff during Kinderboekenweek for project%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 1 - class greeting]
minidialog(bookworm_class_5_elm1, [type=classwide, function=greeting]).
move(bookworm_class_5_elm1, s1, say).
text(bookworm_class_5_elm1, s1, "Hallo lieve groep %group_level%  . Wat leuk dat ik jullie vandaag mag ontmoeten!").
next(bookworm_class_5_elm1, s1, "true",  s2).

move(bookworm_class_5_elm1, s2, say).
anim(bookworm_class_5_elm1, s2, file, 'resources/gestures/wave1.json').
leds(bookworm_class_5_elm1,  s2, reset).
next(bookworm_class_5_elm1, s2, "true",  s3).

move(bookworm_class_5_elm1, s3, question).
moveConfig(bookworm_class_5_elm1, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_class_5_elm1, s3, "Vorig jaar hebben wij TBC.").
next(bookworm_class_5_elm1, s3, "success", s4).
next(bookworm_class_5_elm1, s3, "fail", s4).

move(bookworm_class_5_elm1, s3, say).
text(bookworm_class_5_elm1, s3, "End greeting.").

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
