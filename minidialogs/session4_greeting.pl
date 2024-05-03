%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	               Session 4 - greeting                                   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(greeting_4, [type=book, function=chat]).

move(greeting_4, s1, say).
text(greeting_4, s1, "Hallo daar! Wat fijn om je weer te zien.").
next(greeting_4, s1, "true", s2).

move(greeting_4, s2, say).
text(greeting_4, s2, "Vandaag is een bijzondere dag, want dit is onze laatste boek gesprekje.").
next(greeting_4, s2, "true", s3).

move(greeting_4, s3, question).
moveConfig(greeting_4, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(greeting_4, s3, "Hoe gaat het, heb je iets speciaals beleefd sinds onze laatste ontmoeting?").
next(greeting_4, s3, "true", s4).

move(greeting_4, s4, say).
text(greeting_4, s4, "Dat klinkt interessant! Dank je wel voor het delen.").
next(greeting_4, s4, "true", s5).

move(greeting_4, s5, say).
%TODO: not sure how to define correctly
moveConfig(greeting_4, s5, [type=input, context="XXX", options=['0', '10', '5'], umVariable=reading_progress]).
next(greeting_4, s5, "10", s6finished).
next(greeting_4, s5, "_others", s6inprogress). % use _others to indicate all the other answers
next(greeting_4, s5, "fail", s6inprogress).

% if reading_progress != 10 : not finished
move(greeting_4, s6inprogress, question).
moveConfig(greeting_4, s6inprogress, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_progress_text]).
text(greeting_4, s6inprogress, "En hoe ging het eigenlijk met het lezen van ons boek?").
% Or text(transition_books, s2, "Kun je me vertellen hoe het lezen van dit boek voor jou is geweest?").
next(greeting_4, s6inprogress, "true", s6inprogress_1).

move(greeting_4, s6inprogress_1, say).
text(greeting_4, s6inprogress_1, "Bedankt voor het delen! .").
next(greeting_4, s6inprogress_1, "true", s10).

% if reading_progress == 10 : finished
move(greeting_4, s6finished, question).
moveConfig(greeting_4, s6finished, [type=yesno, context='answer_yesno']).
text(greeting_4, s6finished, "Klopt het dat je het hele boek hebt uitgelezen?").
next(greeting_4, s6finished, 'answer_yes', s6finished_yes).
next(greeting_4, s6finished, 'answer_no', s6finished_no).

move(greeting_4, s6finished_yes, say).
text(greeting_4, s6finished_yes, "Dat is geweldig! Wat knap van je.").
next(greeting_4, s6finished_yes, "true", s6).

move(greeting_4, s6finished_no, say).
text(greeting_4, s6finished_no, "Mijn excuses voor de verwarring! Het was ook niet mijn verwachting dat je het al uit zou hebben.").
next(greeting_4, s6finished_no, "true", s6finished_no_2).

move(greeting_4, s6finished_no_2, question).
moveConfig(greeting_4, s6finished_no_2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_progress_text]).
text(greeting_4, s6finished_no_2, "Hoe ging het met het lezen sinds onze laatste gesprekje?").
next(greeting_4, s6finished_no_2, "true", s6finished_no_3).

move(greeting_4, s6finished_no_3, say).
text(greeting_4, s6finished_no_3, "Bedankt voor het delen! .").
next(greeting_4, s6finished_no_3, "true", s7).

move(greeting_4, s7, question).
moveConfig(greeting_4, s7, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(greeting_4, s7, "Heb je het boek nog vers in je geheugen?").
next(greeting_4, s7, "true", s8).

move(greeting_4, s8, say).
text(greeting_4, s8, "Prima.").
next(greeting_4, s8, "true", s9).

move(greeting_4, s9, say).
text(greeting_4, s9, "Ik kijk er enorm naar uit om vandaag met jou te praten en samen terug te blikken op wat we allemaal hebben gelezen!").

 