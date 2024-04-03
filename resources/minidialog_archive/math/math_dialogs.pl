%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      	 SOROCOVA		           %%%
%%%  	   Math Minidialogs for math tutoring robot        %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Beroep				                   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Loon van asssitent
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(sor_math_beroep_loon, [type=math, theme=beroep, topic=loon]).
dependencies(sor_math_beroep_loon, [[[history=dagdromen_beroep, filter=green]]]).

move(sor_math_beroep_loon, s1, say).
text(sor_math_beroep_loon,  s1, "Ik heb een tijdje gewerkt als assistent").
math_generate(sor_math_beroep_loon, s1).
set_umvariable(sor_math_beroep_loon, s1, beroep_van_kind, piloot). 
next(sor_math_beroep_loon,  s1, "true",  s2).

move(sor_math_beroep_loon, s2, say).
text(sor_math_beroep_loon, s2, "van een %beroep_van_kind%.").
next(sor_math_beroep_loon, s2, "true", s3).

move(sor_math_beroep_loon, s3, say).
text(sor_math_beroep_loon, s3, "Ik verdiende toen %math_left% euro per uur en ik heb in totaal %math_right% uur gewerkt.").
next(sor_math_beroep_loon, s3, "true", s4).

move(sor_math_beroep_loon, s4, say).
text(sor_math_beroep_loon, s4, "Hoeveel heb ik in totaal verdiend als %beroep_van_kind% assistent?").
insert_minidialog(sor_math_beroep_loon, s4, math_next).
insert_minidialog(sor_math_beroep_loon, s4, math_dialog).

% Collega's
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(sor_math_beroep_collega, [type=math, theme=beroep, topic=collega]).
dependencies(sor_math_beroep_collega, [[[history=sor_math_beroep_loon, filter=green]]]).

move(sor_math_beroep_collega, s1, say).
math_generate(sor_math_beroep_collega, s1).
set_umvariable(sor_math_beroep_collega, s1, beroep_van_kind, piloot). 
next(sor_math_beroep_collega,  s1, "true",  s2).

move(sor_math_beroep_collega, s2, say).
text(sor_math_beroep_collega, s2, "De %beroep_van_kind% waar ik assistent van ben geweest.").
next(sor_math_beroep_collega, s2, "true", s3).

move(sor_math_beroep_collega, s3, say).
text(sor_math_beroep_collega, s3, "Die werkte bij een bedrijf met %math_left% afdelingen. En in elke afdeling werkte %math_right% collega's.").
next(sor_math_beroep_collega, s3, "true", s4).

move(sor_math_beroep_collega, s4, say).
text(sor_math_beroep_collega, s4, "Hoeveel collega's had mijn %beroep_van_kind% in totaal?").
insert_minidialog(sor_math_beroep_collega, s4, math_next).
insert_minidialog(sor_math_beroep_collega, s4, math_dialog).

% Koffie
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(sor_math_beroep_koffie, [type=math, theme=beroep, topic=koffie]).
dependencies(sor_math_beroep_koffie, [[[history=dagdromen_beroep, filter=green]]]).

move(sor_math_beroep_koffie, s1, say).
math_generate(sor_math_beroep_koffie, s1).
set_umvariable(sor_math_beroep_koffie, s1, beroep_van_kind, piloot). 
next(sor_math_beroep_koffie,  s1, "true",  s2).

move(sor_math_beroep_koffie, s2, continuator).
next(sor_math_beroep_koffie, s2, [[personalization=1]], s3per).
next(sor_math_beroep_koffie, s2, [[personalization=0]], s3noper).

move(sor_math_beroep_koffie, s3per, say).
text(sor_math_beroep_koffie, s3per, "Weet je nog dat ik ooit assistent van een %beroep_van_kind% ben geweest?").
next(sor_math_beroep_koffie, s3per, "true", s4).

move(sor_math_beroep_koffie, s3noper, say).
text(sor_math_beroep_koffie, s3noper, "Ik ben een tijdje assistent geweest van een %beroep_van_kind%.").
next(sor_math_beroep_koffie, s3noper, "true", s4).

move(sor_math_beroep_koffie, s4, say).
text(sor_math_beroep_koffie, s4, "Mijn %beroep_van_kind% dronk heel veel koffie.").
next(sor_math_beroep_koffie, s4, "true", s5).

move(sor_math_beroep_koffie, s5, say).
text(sor_math_beroep_koffie, s5, "Wel %math_left% kopjes koffie per dag.").
next(sor_math_beroep_koffie, s5, "true", s6).

move(sor_math_beroep_koffie, s6, say).
text(sor_math_beroep_koffie, s6, "Ik heb %math_right% dagen gewerkt als assistent.").
next(sor_math_beroep_koffie, s6, "true", s7).

move(sor_math_beroep_koffie, s7, say).
text(sor_math_beroep_koffie, s7, "Hoeveel kopjes koffie heb ik gebracht?").
insert_minidialog(sor_math_beroep_koffie, s7, math_next).
insert_minidialog(sor_math_beroep_koffie, s7, math_dialog).

% Email
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
minidialog(sor_math_beroep_email, [type=math, theme=beroep, topic=email]).
dependencies(sor_math_beroep_email, [[[history=sor_math_beroep_koffie, filter=green]]]).

move(sor_math_beroep_email, s1, say).
math_generate(sor_math_beroep_email, s1).
set_umvariable(sor_math_beroep_email, s1, beroep_van_kind, piloot). 
next(sor_math_beroep_email,  s1, "true",  s2).

move(sor_math_beroep_email, s2, say).
text(sor_math_beroep_email, s2, "Als assistent van een %beroep_van_kind% moest ik ook meeltjes typen.").
next(sor_math_beroep_email, s2, "true", s3).

move(sor_math_beroep_email, s3, say).
text(sor_math_beroep_email, s3, "Ik heb in totaal %math_left% meeltjes getypt.").
next(sor_math_beroep_email, s3, "true", s4).

move(sor_math_beroep_email, s4, say).
text(sor_math_beroep_email, s4, "In elke meeltje zaten %math_right% woorden.").
next(sor_math_beroep_email, s4, "true", s5).

move(sor_math_beroep_email, s5, say).
text(sor_math_beroep_email, s5, "Hoeveel woorden heb ik uiteindelijk moeten typen?").
insert_minidialog(sor_math_beroep_email, s5, math_next).
insert_minidialog(sor_math_beroep_email, s5, math_dialog).
