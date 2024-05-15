%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 3:                                                 %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(reading_progress, [type=book, function=chat]).

move(reading_progress, s1, say).
text(reading_progress, s1, "Laten we het nu over het boek hebben. Ik ben echt benieuwd naar je leeservaring!").
next(reading_progress, s1, "true", s2).

% Store this in redis, so we can analyse it and LLM can also use it further personalization
move(reading_progress, s2, question).
moveConfig(reading_progress, s2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_progress_text]).
text(reading_progress, s2, "Hoe ging het eigenlijk met het lezen van ons boek?").
% Or text(transition_books, s2, "Kun je me vertellen hoe het lezen van dit boek voor jou is geweest?").
next(reading_progress, s2, "success", s3).
next(reading_progress, s2, "fail", s3).

move(reading_progress, s3, say).
text(reading_progress, s3, "Bedankt voor het delen! Dat is heel nuttig om te weten, want ik probeer altijd van alles te leren en te verbeteren.").


 