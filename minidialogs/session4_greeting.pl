%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	               Session 4 - greeting                                   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(greeting_4, [type=book, function=chat]).

move(greeting_4, s1, say).
text(greeting_4, s1, "Hallo %first_name% ! Wat fijn om je weer te zien.").
next(greeting_4, s1, "true", s2).

%TODO add the handshake

move(greeting_4, s2, say).
text(greeting_4, s2, "Vandaag is een bijzondere dag, want dit is onze laatste boekgesprek.").
next(greeting_4, s2, "true", s3).

move(greeting_4, s3, question).
moveConfig(greeting_4, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(greeting_4, s3, "Hoe gaat het, heb je iets speciaals beleefd sinds onze laatste ontmoeting?").
next(greeting_4, s3, "success", s4).
next(greeting_4, s3, "fail", s4).

move(greeting_4, s4, say).
text(greeting_4, s4, "Dat klinkt interessant! Dank je wel voor het delen.").
next(greeting_4, s4, "true", s5).

move(greeting_4, s5, continuator).
% In the current design the operator asks the child "hoe ging het met lezen, hoe ver ben je" prior to session 3 and session 4.
% and updates the book_finished flag to yes in case it the child finished reading
% localVariable(book_finished, "yes")  book_finished = yes, book_finished = no
next(greeting_4, s5, [[umVariable=book_finished, filter=green, values=["Yes"]]], s6finished). % filter=green means match. filter=red means anything but
next(greeting_4, s5, [[umVariable=book_finished, filter=green, values=["No"]]], s6inprogress).
next(greeting_4, s5, "true", s2fiction). % default fallback

move(greeting_4, s6inprogress, question).
moveConfig(greeting_4, s6inprogress, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_progress_text]).
text(greeting_4, s6inprogress, "En hoe ging het eigenlijk met het lezen van het boek?").
% Or text(transition_books, s2, "Kun je me vertellen hoe het lezen van dit boek voor jou is geweest?").
next(greeting_4, s6inprogress, "success", s6inprogress_1).
next(greeting_4, s6inprogress, "fail", s6inprogress_1).


move(greeting_4, s6inprogress_1, say).
text(greeting_4, s6inprogress_1, "Bedankt voor het delen!").
next(greeting_4, s6inprogress_1, "true", s7).

move(greeting_4, s6finished, question).
moveConfig(greeting_4, s6finished, [type=yesno, context='answer_yesno']).
text(greeting_4, s6finished, "Klopt het dat je het hele boek hebt uitgelezen?").
next(greeting_4, s6finished, 'answer_yes', s6finished_yes).
next(greeting_4, s6finished, 'answer_no', s6finished_no).

move(greeting_4, s6finished_yes, say).
text(greeting_4, s6finished_yes, "Dat is geweldig! Wat knap van je.").
next(greeting_4, s6finished_yes, "true", s7).

move(greeting_4, s6finished_no, say).
text(greeting_4, s6finished_no, "Mijn excuses voor de verwarring! Het was ook niet mijn verwachting dat je het al uit zou hebben.").
next(greeting_4, s6finished_no, "true", s6finished_no_2).

move(greeting_4, s6finished_no_2, question).
moveConfig(greeting_4, s6finished_no_2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_progress_text]).
text(greeting_4, s6finished_no_2, "Hoe ging het met het lezen sinds onze laatste gesprekje?").
next(greeting_4, s6finished_no_2, "success", s6finished_no_3).
next(greeting_4, s6finished_no_2, "fail", s6finished_no_3).


move(greeting_4, s6finished_no_3, say).
text(greeting_4, s6finished_no_3, "Bedankt voor het delen! .").
next(greeting_4, s6finished_no_3, "true", s7).

move(greeting_4, s7, question).
moveConfig(greeting_4, s7, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(greeting_4, s7, "Heb je het boek nog vers in je geheugen?").
next(greeting_4, s7, "success", s8).
next(greeting_4, s7, "fail", s8).


move(greeting_4, s8, say).
text(greeting_4, s8, "Prima.").
next(greeting_4, s8, "true", s9).

move(greeting_4, s9, say).
text(greeting_4, s9, "Ik kijk er enorm naar uit om vandaag met jou te praten en samen terug te kijken op wat we allemaal hebben gelezen!").

 