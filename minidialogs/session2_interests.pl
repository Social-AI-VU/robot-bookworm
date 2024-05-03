%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 2: interests                                       %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(interests_2, [type=book, function=interests]).
move(interests_2, s1, say).
text(interests_2, s1, "Over hobby's gesproken, de vorige keer hebben we het gehad over dingen die je leuk vindt om te doen.").
next(interests_2, s1, "true", s2).

move(interests_2, s2, question).
%TODO persist in redis
moveConfig(interests_2, s2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=free_timespend]).
text(interests_2, s2, "Zou je me nog meer willen vertellen over wat je graag doet in je vrije tijd?").
next(interests_2, s2, "true", s4).

move(interests_2, s4, say).
text(interests_2, s4, "Dat klinkt echt leuk!").
next(interests_2, s4, "true", s5).

move(interests_2, s5, say).
text(interests_2, s5, "Het is geweldig om te horen dat je actief bezig bent met dingen die je interesseren.").
next(interests_2, s5, "true", s6).

move(interests_2, s6, question).
moveConfig(interests_2, s6, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(interests_2, s6, "Kun je een verhaal of een moment delen waarbij een van je hobby's je echt blij maakte?").
next(interests_2, s6, "true", s7).

%TODO: ask the child to press on the foot sensor when finished?
move(interests_2, s7, say).
text(interests_2, s7, "Dat is een leuk verhaal! Het is mooi om te zien hoe jouw activiteiten je zoveel vreugde kunnen geven.").
next(interests_2, s7, "true", s8).


move(interests_2, s10, say).
text(interests_2, s10, "Ik kijk uit naar onze volgende gesprekje om je nog beter meer te leren kennen!").




 