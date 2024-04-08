%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		    Templates: questions		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%% Explanation  %%%
% There are three main types of questions: yesno, openend, and input.

% Yes 
move(robospelen_1_coach, s6, question).
moveConfig(robospelen_1_coach, s6, [type=yesno, context='answer_yesno', umVariable=coach_goed_idee]).
text(robospelen_1_coach, s6, "Lijkt dat je een goed idee?").
next(robospelen_1_coach, s6, "answer_yes", s7ja1).
next(robospelen_1_coach, s6, "fail", s7ja1).
next(robospelen_1_coach, s6, "answer_no", s7nee1).
next(robospelen_1_coach, s6, "answer_dontknow", s7nee1).


move(dagdromen_beroep, s8, question).
moveConfig(dagdromen_beroep, s8, [type=input, context="professions", options=['Dokter', 'Politieagent', 'Influencer', 'Voetballer', 'Leraar', 'Kunstenaar'], fast=yes, topics=[success=['_answer']], umVariable=beroep_van_kind]).
text(dagdromen_beroep, s8, "Wat wil jij later worden?").
%next(dagdromen_beroep, s8, "influencer", s9success1).
%next(dagdromen_beroep, s8, "_others", s9success1).
next(dagdromen_beroep, s8, "success", s9success1).
next(dagdromen_beroep, s8, "fail", s9fail1). 

move(dagdromen_beroep, s9fail1, question).
moveConfig(dagdromen_beroep, s9fail1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(dagdromen_beroep, s9fail1, "Dat beroep ken ik niet. Wat moet je dan doen?").
next(dagdromen_beroep, s9fail1, "success", s9fail2).
next(dagdromen_beroep, s9fail1, "fail", s9fail2).