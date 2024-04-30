%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Session 2: finding initial connections following the co-reading        %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Invite the child to reflect on the book chapter they just read aloud.

move(initial_connections, s1, say).
text(initial_connections, s1, "Laten we even terugdenken aan wat je net hebt gelezen.").
next(initial_connections, s1, "true", s2).

move(initial_connections, s2, question).
moveConfig(initial_connections, s2, [type=yesno, context='answer_yesno']).
text(initial_connections, s2, "In dit stuk, was er iets dat je beetje interessant vond of dat te maken heeft met wat je leuk vindt?").
next(initial_connections, s2, 'answer_yes', s3).
next(initial_connections, s2, 'answer_no', s2no).
next(initial_connections, s2, 'answer_dontknow', s2no).
next(initial_connections, s2, 'fail', s2no).

move(session2, s3, say).
text(session2, s3, "Dat is leuk om te horen! Het is gaf als je iets in een boek vindt dat echt bij jou past.").
next(session2, s3, "true", s4).

move(session2, s4, say).
moveConfig(initial_connections, s4, [type=openend, context='answer_open']).
text(session2, s4, "Kun je meer vertellen over?").
next(session2, s4, "true", s5).

move(session2, s5, say).
text(session2, s5, "Dat is interessant! Het kan echt leuk zijn om te ontdekken hoe de dingen die je leest verband houden met je eigen ervaring of wat je leuk vindt, toch?").
next(session2, s5, "true", s6).

move(session2, s2no, say).
text(session2, s2no, "Dat is ook prima. Soms moeten we dieper graven of meer lezen om die connecties te vinden.").
next(session2, s2no, "true", s7).

move(session2, s7, say).
text(session2, s7, "Probeer tijdens het lezen te letten op andere dingen die je misschien interessant vindt of die verband houden met je hobby's.").
next(session2, s7, "true", s7).

