%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 2: connective chat      - optional                 %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(connective_chat, [type=book, function=coreading]).
move(connective_chat, s1, say).
text(connective_chat,  s1, "Start connective chat to bridge between the book handover and reading strategy discussion.").
next(connective_chat,  s1, "true",  s2).

move(connective_chat, s2, say).
text(connective_chat, s2, "End chat, transition to other reading strategies.").
 