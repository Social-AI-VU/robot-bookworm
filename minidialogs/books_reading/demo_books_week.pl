%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Demo for project kickoff during Kinderboekenweek for project%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(books_demo_intro, [type=functional, function=creation]).

move(books_demo_intro, s1, say).
text(books_demo_intro,  s1, "Hallo lieve groep %group_level%!. Wat leuk dat ik jullie vandaag mag ontmoeten!”).
anim(books_demo_intro,  s2, file, 'resources/gestures/wave1.json').
leds(books_demo_intro,  s2, reset).
next(books_demo_intro,  s1, "true",  s2).

