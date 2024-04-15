%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 2: conclusion                                      %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%  Session 2: finalize"
minidialog(conclusion_session_2, [type=book, function=coreading]).
move(conclusion_session_2, s1, say).
text(conclusion_session_2,  s1, "Start concluding.").
next(conclusion_session_2,  s1, "true",  s2).

% "If time allows, here we will add an LLM generated intriguing observation about what is to look forward to in the beginning of the book. 
% Maybe even connecting it to child's interest
% e.g : "In this book you are about to read, something very surprising is happening to the main character in the beginning. And it has to do with horses, which I know you like!
% Really looking forward to talk about it next time, when me you have read the first chapters!"
% This might also be connected to the interest1-observation-question dialog, which takes place in the second session.

% inject LLM - generated intriguing observation

move(conclusion_session_2, s2, say).
text(conclusion_session_2, s2, "End session.").
 