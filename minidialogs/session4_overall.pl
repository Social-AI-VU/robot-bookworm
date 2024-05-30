%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 4 draft - fiction books                            %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% greeting_4: 
% discussion_favorites: favorite character, favorite event/ what did you learn, how can you apply it + humor 
% discussion_summary_connection: final question about connection child found between him and the book. offering his own opinion

% TODO: add
% summer_reading: what are you planning to read during the summer 
% library_advertisement: mention that this book and others can be obtained at the library 
% + handing out future reading recommendation list
 % goodbye_4_intervention: farewell

% WIP
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%    Summer Reading Plans    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(summer_plans, [type=book, function=chat]).

move(summer_plans, s1, question).
moveConfig(summer_plans, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(summer_plans, s1, "Wat ben je van plan te lezen tijdens de zomer?").
next(summer_plans, s1, "success", s2).
next(summer_plans, s1, "fail", s2).

move(summer_plans, s2, say).
text(summer_plans, s2, "Dat klinkt als een leuk boek voor de zomer!").
next(summer_plans, s2, "true", s3).

move(summer_plans, s3, say).
text(summer_plans, s3, "Something else!").
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%    Future Reading Recommendation    %%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(reading_recommendation, [type=book, function=chat]).

move(reading_recommendation, s1, say).
text(reading_recommendation, s1, "Ik heb een lijst met aanbevolen boeken voor je toekomstige leesavonturen. Hier is die!").
next(reading_recommendation, s1, "true", s2).
 
move(reading_recommendation, s2, say).
text(reading_recommendation, s2, "Something else!").
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%    Library Advertisement    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(library_ad, [type=book, function=chat]).

move(library_ad, s1, say).
text(library_ad, s1, "Eigelijk, wist je dat je dit boek en vele andere boeken in de bibliotheek kunt vinden?").

 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%    Farewell    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

 minidialog(session4_goodbye, [type=book, function=chat]).

move(library_ad, s1, say).
text(library_ad, s1, "Wist je dat je dit boek en vele andere boeken in de bibliotheek kunt vinden?").
 
