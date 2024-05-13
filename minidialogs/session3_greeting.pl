%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                       Session: Greeting and Check-In                         %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(greeting_3, [type=book, function=chat]).
move(greeting_3, s1, say).
text(greeting_3, s1, "Hallo! Fijn om je weer te zien. Ik heb naar ons gesprek uitgekeken.").
next(greeting_3, s1, "true", s2).

move(greeting_3, s2, question).
moveConfig(greeting_3, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(greeting_3, s2, "Hoe is je dag tot nu toe, kan je me iets leuks vertellen dat vandaag gebeurd is?").
next(greeting_3, s2, "success", s3).
next(greeting_3, s2, "fail", s3).

move(greeting_3, s3, say).
text(greeting_3, s3, "Dat klinkt interessant! Bedankt dat je dat met me hebt gedeeld.").
next(greeting_3, s3, "true", s4).

move(greeting_3, s4, say).
text(greeting_3, s4, "Mijn dag begon met een leuk avontuur. Ik heb een ritje naar school gemaakt, wat altijd een spannende manier is om de dag te beginnen!.").
next(greeting_3, s4, "true", s5).

move(greeting_3, s5, say).
text(greeting_3, s5, "En nu ben ik echt enthousiast over onze sessie vandaag. We gaan veel interessante dingen bespreken!").