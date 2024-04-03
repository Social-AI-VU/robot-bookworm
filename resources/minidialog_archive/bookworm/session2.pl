%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Leesrobot/Bookworm project - Session 2 %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(session2, [type=functional, function=greeting]).

move(session2, s1, say).
text(session2,  s1, "Hallo %first_name%! Wat leuk dat je langs komt").
next(session2,  s1, "true",  s2).

move(session2, s2, say).
text(session2,  s2, "Want elke keer dat je een boek opent, begint er een nieuw avontuur.").
next(session2,  s2, "true",  s3).

move(session2, s3, say).
text(session2,  s3, "Tot ziens, %first_name%, en blijf lezen met plezier!").

