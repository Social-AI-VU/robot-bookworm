%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 3: connections                                    %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Enhancing Active Reading 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(book_connections, [type=book, function=connection]).

move(book_connections, s1, question).
moveConfig(book_connections, s1, [type=yesno, context='answer_yesno']).
text(book_connections, s1, "Heb je tijdens het lezen iets opgemerkt dat verband hield met dingen die je leuk vindt of interessant vindt?").
next(book_connections, s1, 'answer_yes', s2_yes).
next(book_connections, s1, 'answer_no', s17_no).
next(book_connections, s1, 'answer_dontknow', s17_no).
next(book_connections, s1, 'fail', s17_no).

move(book_connections, s2_yes, say).
text(book_connections, s2_yes, "Dat is echt boeiend! Het is altijd speciaal als een boek iets persoonlijks raakt.").
next(book_connections, s2_yes, "true", s2_yes_1).

move(book_connections, s2_yes_1, question).
moveConfig(book_connections, s2_yes_1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(book_connections, s2_yes_1, "Kun je meer vertellen over wat dat voor jou betekende?").
next(book_connections, s2_yes_1, "success", s3).
next(book_connections, s2_yes_1, "fail", s3).

move(book_connections, s2_no, say).
text(book_connections, s2_no, "Dat is prima. Soms zie je misschien niet meteen iets dat je aanspreekt of dat meteen klikt.").
next(book_connections, s2_no, "true", s2_no_0).

move(book_connections, s2_no_0, say).
text(book_connections, s2_no_0, "Denk eens na over je hobby's of activiteiten die je leuk vindt.").
next(book_connections, s2_no_0, "true", s2_no_1).

move(book_connections, s2_no_1, question).
moveConfig(book_connections, s2_no_1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(book_connections, s2_no_1, "Was er iets in het boek, zoals een personage of gebeurtenis, dat je deed denken aan deze dingen?").
%Bijvoorbeeld, iets grappigs dat een personage deed of iets spannends dat gebeurde. Kan je zo iets bedenken?").
next(book_connections, s2_no_1, "success", s3).
next(book_connections, s2_no_1, "fail", s3).

move(book_connections, s3, say).
text(book_connections, s3, "Bedankt voor het delen! Het is leuk als iets in het boek je aanspreekt.").
