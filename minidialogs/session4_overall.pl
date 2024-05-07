%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 4 draft - fiction books                            %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% greeting_4: 
% discussion_favorites: favorite character, favorite event/ what did you learn, how can you apply it
% discussion_humor: 
% discussion_summary_connection: final question about connection child found between him and the book. offering his own opinion
% summer_reading: what are you planning to read during the summer
% library_advertisement: mention that this book and others can be obtained at the library 
% goodbye_4_intervention: farewell

% TODO: fiction vs non-fiction book
% TODO: distinguish between reading_progress: "zero", "in progress" and "finished" 



minidialog(session4, [type=book, function=chat]).
move(session4, s1, say).
text(session4,  s1, "Last session for conclusion.").
next(session4,  s1, "true",  s2).

% Most likely only applicable to fiction book
% Favorite character
move(session4, s2, question).
moveConfig(session4, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(session4, s2, "Who was your favorite character is the book?").
next(session4, s2, "true", s3).
next(session4, s2, "false", s3).


move(session4, s3, question).
moveConfig(session4, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(session4, s3, "Why was he favorite, what made it special for you?").
next(session4, s3, "true", s4).
next(session4, s3, "false", s4).


% Most likely only applicable to fiction book
% Favorite event
move(session4, s4, question).
moveConfig(session4, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(session4, s4, "Was was the most interesting moment in the book?").
next(session4, s4, "true", s5).
next(session4, s4, "false", s5).

% TODO: change into yes/no?

% Most likely only applicable to fiction book? Or can re-rephrased to suit both?
% Humor 
move(session4, s5, say).
text(session4, s5, "Ik moest lachen om enkele grappen in het boek.").
next(session4, s5, "true", s11).

move(session4, s11, question).
moveConfig(session4, s11, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(session4, s11, "Had jij een favoriet grappig moment in het boek, iets dat je echt aan het lachen maakte?").
next(session4, s11, "true", s12).
next(session4, s11, "false", s12).

% TODO: change into yes/no?

move(session4, s12, say).
text(session4, s12, "Grappig he? Humor maakt een verhaal zoveel leuker. Het is geweldig dat je dat moment zo grappig vond.").

% Applicable to both fiction and non-fiction book

% Lasting impact: What do you think you will remember about this book after a year or so?
% Knowledge Gained: What did you learn from the book?
% Specifics and Favorites: Why was it so special?
% Practical Application: How can you apply this information in your own life?

% Active Reading - Connections (LLM)

% TODO: here we will use LLM generated connections_active_reading 
% the robot tells what connection it found between the child and the book.
% "Now that you read more, had you noticed more connections between your own interests and the content of the book?"
% .. "Cool. Now, let me see (revisit) what connections I myself made when I was picking this book up for you. 
% There were cats and you like cats etc.. (hopefully, something more creative LLM will come up with)"

move(session4, s13, say).
text(session4, s13, "End chat.").
 