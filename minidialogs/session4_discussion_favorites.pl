%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 4  discussion_favorites                            %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Work IN PROGRESS
minidialog(discussion_favorites, [type=book, function=chat]).
move(discussion_favorites, s1, say).
text(discussion_favorites,  s1, "Last session for conclusion.").
next(discussion_favorites,  s1, "true",  s2).

move(discussion_favorites, s2, say).
%TODO: Check it is a fiction book. assuming boolean is_fiction variable. isnot sure how to define correctly
moveConfig(discussion_favorites, s2, [type=input, context="XXX", options=['0', '1'], umVariable=is_fiction]).
next(discussion_favorites, s2, "1", s2fiction).
next(discussion_favorites, s2, "0", s2nonfiction).
next(discussion_favorites, s2, "fail", s2fiction).

%%%%%%%%%%%               Fiction          %%%%%%%%%%%%%%%%%%%%%%%%%%
% Most likely only applicable to fiction book
% Favorite character
move(discussion_favorites, s2fiction, question).
moveConfig(discussion_favorites, s2fiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s2fiction, "Wie was jouw favoriete personage in het boek?").
next(discussion_favorites, s2fiction, "true", s3).

move(discussion_favorites, s3fiction, question).
moveConfig(discussion_favorites, s3fiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s3fiction, "Waarom was dit personage jouw favoriet, at maakte het speciaal voor jou?").
next(discussion_favorites, s3fiction, "true", s3fiction_response).

move(discussion_favorites, s3fiction_followup, question).
moveConfig(discussion_favorites, s3fiction_followup, [type=yesno, context='answer_yesno']).
text(discussion_favorites, s3fiction_followup, "Doet dit personage je misschien denken aan een vriend of soms aan jezelf?").
next(discussion_favorites, s3fiction_followup, "answer_yes", s3fiction_response).
next(discussion_favorites, s3fiction_followup, "answer_no", s3fiction_response).
next(discussion_favorites, s3fiction_followup, "answer_dontknow", s3fiction_response).
next(discussion_favorites, s3fiction_followup, 'fail', s3fiction_response).

move(discussion_favorites, s3fiction_response, say).
text(discussion_favorites, s3fiction_response, "Bedankt voor het delen! Favoriete personages kunnen echt bijzonder zijn.").
next(discussion_favorites, s3fiction_response, "true", s4fiction).


% Most likely only applicable to fiction book
% Favorite event
move(discussion_favorites, s4fiction, question).
moveConfig(discussion_favorites, s4fiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s4fiction, "Wat vond je het meest interessante moment in het book?").
next(discussion_favorites, s4fiction, "true", s5fiction).
% TODO: change into yes/no?

% Most likely only applicable to fiction book? Or can re-rephrased to suit both?
% Humor 
move(discussion_favorites, s5fiction, say).
text(discussion_favorites, s5fiction, "Ik moest lachen om enkele grappen in het boek.").
next(discussion_favorites, s5fiction, "true", s6fiction).

move(discussion_favorites, s6fiction, question).
moveConfig(discussion_favorites, s6fiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s6fiction, "Had jij een favoriet grappig moment in het boek, iets dat je echt aan het lachen maakte?").
next(discussion_favorites, s6fiction, "true", s7fiction).
% TODO: change into yes/no -> then question Vertel ...
 
move(discussion_favorites, s7fiction, say).
text(discussion_favorites, s7fiction, "Grappig he? Humor maakt een verhaal zoveel leuker. Het is geweldig dat je dat moment zo grappig vond.").

%%%%%%%%%%%              Non Fiction          %%%%%%%%%%%%%%%%%%%%%%%%%%
move(discussion_favorites, s2nonfiction, question).
moveConfig(discussion_favorites, s2nonfiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s2nonfiction, "Wat is het meest interessante dat je hebt geleerd uit dit boek?").
next(discussion_favorites, s2nonfiction, "true", s3nonfiction).

move(discussion_favorites, s3nonfiction, question).
moveConfig(discussion_favorites, s3nonfiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s3nonfiction, "Waarom was het zo bijzonder?").
next(discussion_favorites, s3nonfiction, "true", s4nonfiction).

move(discussion_favorites, s4nonfiction, question).
moveConfig(discussion_favorites, s4nonfiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s4nonfiction, "Hoe kun je deze informatie toepassen in je eigen leven?").
next(discussion_favorites, s4nonfiction, "true", s8).


%%%%%%%%%%%              Both          %%%%%%%%%%%%%%%%%%%%%%%%%%
move(discussion_favorites, s8, question).
moveConfig(discussion_favorites, s8, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s8, "Wat denk je dat je over een jaar of zo van dit boek zult herinneren?").
next(discussion_favorites, s8, "true", s9).

move(discussion_favorites, s9, question).
moveConfig(discussion_favorites, s9, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s9, "Waarom is dit zo bijzonder herinneringswaardig?").

