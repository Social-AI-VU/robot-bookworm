%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Session 2: finding initial connections following the co-reading        %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Invite the child to reflect on the book chapter they just read aloud.
minidialog(first_connections, [type=book, function=connections]).

move(first_connections, s1, say).
text(first_connections, s1, "Laten we even terugdenken aan wat je net hebt gelezen.").
next(first_connections, s1, "true", s2).

move(first_connections, s2, question).
moveConfig(first_connections, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(first_connections, s2, "In dit stuk, was er iets dat je beetje interessant vond of dat te maken heeft met wat je leuk vindt?").
next(first_connections, s2, 'answer_yes', s3).
next(first_connections, s2, 'answer_no', s2no).
next(first_connections, s2, 'answer_dontknow', s2no).
next(first_connections, s2, 'fail', s2no).

move(first_connections, s3, say).
text(first_connections, s3, "Dat is leuk om te horen! Het is gaf als je iets in een boek vindt dat echt bij jou past.").
next(first_connections, s3, "true", s4).

move(first_connections, s4, question).
moveConfig(first_connections, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(first_connections, s4, "Kun je meer vertellen over?").
next(first_connections, s4, "true", s5).

move(first_connections, s5, say).
text(first_connections, s5, "Dat is interessant! Het kan echt leuk zijn om te ontdekken hoe de dingen die je leest verband houden met je eigen ervaring of wat je leuk vindt, toch?").
next(first_connections, s5, "true", s6).

move(first_connections, s2no, say).
text(first_connections, s2no, "Dat is ook prima. Soms moeten we dieper graven of meer lezen om die connecties te vinden.").
next(first_connections, s2no, "true", s7).

move(first_connections, s7, say).
text(first_connections, s7, "Probeer tijdens het lezen te letten op andere dingen die je misschien interessant vindt of die verband houden met je hobby's.").

