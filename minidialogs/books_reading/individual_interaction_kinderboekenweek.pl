%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Chit chat interaction for project kickoff during Kinderboekenweek for project%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(chitchat_intro, [type=functional, function=greeting]).

move(chitchat_intro, s1, say).
text(chitchat_intro,  s1, "Hallo %first_name%! Wat leuk dat je langs komt. We gaan vandaar kletsen over boeken").
next(chitchat_intro,  s1, "true",  s2).