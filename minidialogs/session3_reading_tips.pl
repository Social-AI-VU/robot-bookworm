%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 23: tips for reading strategies                    %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(reading_strategy_tips, [type=book, function=coreading]).
move(reading_strategy_tips, s1, say).
text(reading_strategy_tips,  s1, "This block is to offer the child tips for improving reading habits").
next(reading_strategy_tips,  s1, "true",  s2).

move(reading_strategy_tips, s2, say).
text(reading_strategy_tips, s2, "End block, transition to conclusion.").
 