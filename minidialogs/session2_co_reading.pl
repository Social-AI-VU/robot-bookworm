%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 2: co-reading	the first paragraph of the book      %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Once the selected book is presented and handed to the child, the robot invited the child to read a section aloud 
minidialog(co_reading, [type=book, function=coreading]).
move(co_reading, s1, say).
text(co_reading,  s1, "He %first_name% zullen we een stukje lezen uit dit boek? Of beter gezegd").
next(co_reading,  s1, "true",  s2).

move(co_reading, s2, question).
moveConfig(co_reading, s2, [type=yesno, context='answer_yesno']).
text(co_reading, s2, "Zou je een stukje aan mij willen voorlezen?").
next(co_reading, s2, "answer_yes", s3ja1).
next(co_reading, s2, "answer_no", s2nee1).
next(co_reading, s2, "answer_dontknow", s2nee1).
next(co_reading, s2, "fail", s3ja1).

move(co_reading, s3ja1, say).
text(co_reading,  s3ja1, "Super!").
next(co_reading,  s3ja1, "true",  s3ja2).

move(co_reading, s3ja2, say).
text(co_reading,  s3ja2, "Zoek het begin van het eerste hoofdstuk, en lees de eerste alinea of twee.").
next(co_reading,  s3ja2, "true",  s3ja3).

move(co_reading, s3ja3, say).
text(co_reading,  s3ja3, "En als je klaar bent kun je op mijn teen drukken onder het groene lampje.").
moveConfig(co_reading, s3ja3, [eventListener=['true'='RightBumperPressed']]).
leds(co_reading, s3ja3, direct, ["RightFootLeds"], ["green"]).
next(co_reading,  s3ja3, "true",  s3ja4).

move(co_reading, s3ja4, say).
text(co_reading,  s3ja4, "Heel erg bedankt. Wat heb je dat goed voorgelezen! Bizar.").
leds(co_reading, s3ja4, reset).
next(co_reading,  s3ja4, "true",  s4).

move(co_reading, s2nee1, say).
text(co_reading,  s2nee1, "Lees dan een stukje in je hoofd.").
next(co_reading,  s2nee1, "true",  s20nee2).

move(co_reading, s20nee2, say).
text(co_reading,  s20nee2, "En als je klaar bent kun je op mijn teen drukken onder het groene lampje.").
moveConfig(co_reading, s20nee2, [eventListener=['true'='RightBumperPressed']]).
leds(co_reading, s20nee2, direct, ["RightFootLeds"], ["green"]).
next(co_reading,  s20nee2, "true",  s20nee3).

move(co_reading, s20nee3, say).
text(co_reading,  s20nee3, "Zo even tot hier.").
next(co_reading,  s20nee3, "true",  s21).

move(co_reading, s21, question).
moveConfig(co_reading, s21, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(co_reading, s21, "Wat denk je dat er hierna gaat gebeuren in het verhaal? Ik ben heel benieuwd naar jouw ideeën!").
next(co_reading, s21, "true", s2`).

move(co_reading, s22, say).
text(co_reading, s22, "Dat klinkt echt spannend! Ik ben zo benieuwd naar wat je gaat ontdekken terwijl je verder leest!").
 