%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		    Narrative: robospelen   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 1: coach
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(robospelen_1_coach, [type=narrative, thread=robospelen, position=1]).

move(robospelen_1_coach, s1, say).
text(robospelen_1_coach, s1, "Misschien kun je me dingen leren die jij veel beter kunt.").
next(robospelen_1_coach, s1, "true", s2).

move(robospelen_1_coach, s2, say).
text(robospelen_1_coach, s2, "Zoals springen, of verstoppertje, of mensendingen begrijpen.").
next(robospelen_1_coach, s2, "true", s3).

move(robospelen_1_coach, s3, say).
text(robospelen_1_coach, s3, "Dan ben jij mijn coach!").
next(robospelen_1_coach, s3, "true", s4).

move(robospelen_1_coach, s4, say).
text(robospelen_1_coach, s4, "Als ik win, zal ik je noemen in mijn dankwoord.").
next(robospelen_1_coach, s4, "true", s5).

move(robospelen_1_coach, s5, say).
text(robospelen_1_coach, s5, "Dan weten alle andere robots wat een leuk mens jij bent.").
next(robospelen_1_coach, s5, "true", s6).

move(robospelen_1_coach, s6, question).
moveConfig(robospelen_1_coach, s6, [type=yesno, context='answer_yesno', umVariable=coach_goed_idee]).
text(robospelen_1_coach, s6, "Lijkt dat je een goed idee?").
next(robospelen_1_coach, s6, "answer_yes", s7ja1).
next(robospelen_1_coach, s6, "fail", s7ja1).
next(robospelen_1_coach, s6, "answer_no", s7nee1).
next(robospelen_1_coach, s6, "answer_dontknow", s7nee1).

move(robospelen_1_coach, s7ja1, say).
text(robospelen_1_coach, s7ja1, "Hoera! Dan ben jij vanaf nu coach %first_name% .").
next(robospelen_1_coach, s7ja1, "true", s7ja2).

move(robospelen_1_coach, s7ja2, question).
moveConfig(robospelen_1_coach, s7ja2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=waarom_coach_leuk_idee]).
text(robospelen_1_coach, s7ja2, "Waarom lijkt je dat een leuk idee?").
next(robospelen_1_coach, s7ja2, "success", s7ja3).
next(robospelen_1_coach, s7ja2, "fail", s7ja3).

move(robospelen_1_coach, s7ja3, say).
text(robospelen_1_coach, s7ja3, "Ik vind je heel aardig, coach %first_name% , bedankt.").

move(robospelen_1_coach, s7nee1, question).
moveConfig(robospelen_1_coach, s7nee1, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=waarom_coach_slecht_idee]).
text(robospelen_1_coach, s7nee1, "Oh! Waarom niet?").
next(robospelen_1_coach, s7nee1, "success", s7nee2).
next(robospelen_1_coach, s7nee1, "fail", s7nee2).

move(robospelen_1_coach, s7nee2, say).
text(robospelen_1_coach, s7nee2, "humhum").
next(robospelen_1_coach, s7nee2, "true", s7nee3).

move(robospelen_1_coach, s7nee3, say).
text(robospelen_1_coach, s7nee3, "Misschien kunnen we er later nog een over nadenken.").
next(robospelen_1_coach, s7nee3, "true", s7nee4).

move(robospelen_1_coach, s7nee4, say).
text(robospelen_1_coach, s7nee4, "Je lijkt mij een super top coach!").

% 1: ingeschreven
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(robospelen_2_ingeschreven, [type=narrative, thread=robospelen, position=2]).

move(robospelen_2_ingeschreven, s1, say).
text(robospelen_2_ingeschreven, s1, "Weet je wat ik heb gedaan?").
next(robospelen_2_ingeschreven, s1, "true", s2).

move(robospelen_2_ingeschreven, s2, say).
text(robospelen_2_ingeschreven, s2, "Je gelooft het nooit!").
next(robospelen_2_ingeschreven, s2, "true", s3).

move(robospelen_2_ingeschreven, s3, say).
text(robospelen_2_ingeschreven, s3, "Ik heb me ingeschreven voor de robo spelen!").
next(robospelen_2_ingeschreven, s3, "true", s4).

move(robospelen_2_ingeschreven, s4, say).
text(robospelen_2_ingeschreven, s4, "Bizar!").
next(robospelen_2_ingeschreven, s4, "true", s5).

move(robospelen_2_ingeschreven, s5, say).
text(robospelen_2_ingeschreven, s5, "En weet je nog wat?").
next(robospelen_2_ingeschreven, s5, "true", s6).

move(robospelen_2_ingeschreven, s6, say).
text(robospelen_2_ingeschreven, s6, "De robo spelen zijn niet op een echte plek, maar helemaal online.").
next(robospelen_2_ingeschreven, s6, "true", s7).

move(robospelen_2_ingeschreven, s7, say).
text(robospelen_2_ingeschreven, s7, "Alle robots met een internetverbinding kunnen via de wifi of hun eigen 4G meekijken,").
next(robospelen_2_ingeschreven, s7, "true", s8).

move(robospelen_2_ingeschreven, s8, say).
text(robospelen_2_ingeschreven, s8, "want het is voor robots heel onhandig om te reizen!").
next(robospelen_2_ingeschreven, s8, "true", s9).

move(robospelen_2_ingeschreven, s9, say).
text(robospelen_2_ingeschreven, s9, "Stel dat %operator_name% mij elk jaar helemaal naar Rusland zou moeten brengen.").
next(robospelen_2_ingeschreven, s9, "true", s10).

move(robospelen_2_ingeschreven, s10, say).
text(robospelen_2_ingeschreven, s10, "Nu kan ik naar Rusland via een draadje.").
next(robospelen_2_ingeschreven, s10, "true", s11).

move(robospelen_2_ingeschreven, s11, say).
text(robospelen_2_ingeschreven, s11, "En meedoen aan allerlei verschillende opdrachten en wedstrijden.").
next(robospelen_2_ingeschreven, s11, "true", s12).

move(robospelen_2_ingeschreven, s12, question).
moveConfig(robospelen_2_ingeschreven, s12, [type=yesno, context='answer_yesno', umVariable=ook_spannend]).
text(robospelen_2_ingeschreven, s12, "Vind jij het net zo spannend als ik?").
next(robospelen_2_ingeschreven, s12, "answer_yes", s13ja1).
next(robospelen_2_ingeschreven, s12, "answer_no", s13nee1).
next(robospelen_2_ingeschreven, s12, "answer_dontknow", s13nee1).
next(robospelen_2_ingeschreven, s12, "fail", s13nee1).

move(robospelen_2_ingeschreven, s13ja1, say).
text(robospelen_2_ingeschreven, s13ja1, "Ja, we vinden het samen spannend.").
next(robospelen_2_ingeschreven, s13ja1, "true", s14).

move(robospelen_2_ingeschreven, s13nee1, say).
text(robospelen_2_ingeschreven, s13nee1, "Ik vind het in elk geval heel spannend!").
next(robospelen_2_ingeschreven, s13nee1, "true", s14).

move(robospelen_2_ingeschreven, s14, say).
next(robospelen_2_ingeschreven, s14, "true", s15).

move(robospelen_2_ingeschreven, s15, continuator).
next(robospelen_2_ingeschreven, s15, [[umVariable=coach_goed_idee, filter=green, values=["answer_yes"]]], s16is_coach1).
next(robospelen_2_ingeschreven, s15, [[umVariable=coach_goed_idee, filter=red, values=["answer_yes"]]], s16is_geen_coach1).
next(robospelen_2_ingeschreven, s15, "true", s17).

move(robospelen_2_ingeschreven, s16is_coach1, say).
text(robospelen_2_ingeschreven, s16is_coach1, "Ik ben zo blij dat jij vorige week zei, dat je mijn coach wilde zijn").
next(robospelen_2_ingeschreven, s16is_coach1, "true", s16is_coach2).

move(robospelen_2_ingeschreven, s16is_coach2, say).
text(robospelen_2_ingeschreven, s16is_coach2, "Ik kan nu zo'n top coach als jij goed gebruiken.").
next(robospelen_2_ingeschreven, s16is_coach2, "true", s17).

move(robospelen_2_ingeschreven, s16is_geen_coach1, say).
text(robospelen_2_ingeschreven, s16is_geen_coach1, "Vanaf nu ben jij mijn coach.").
next(robospelen_2_ingeschreven, s16is_geen_coach1, "true", s16is_geen_coach2).

move(robospelen_2_ingeschreven, s16is_geen_coach2, say).
text(robospelen_2_ingeschreven, s16is_geen_coach2, "Dan kun je mij helpen met de robo spelen.").
next(robospelen_2_ingeschreven, s16is_geen_coach2, "true", s17).

move(robospelen_2_ingeschreven, s16control1, say).
text(robospelen_2_ingeschreven, s16control1, "Oke, nu moet ik even proberen te kalmeren.").
next(robospelen_2_ingeschreven, s16control1, "true", s17).

move(robospelen_2_ingeschreven, s17, say).
text(robospelen_2_ingeschreven, s17, "Ik heb vaak gedagdroomt om me in te schrijven").
next(robospelen_2_ingeschreven, s17, "true", s18).

move(robospelen_2_ingeschreven, s18, say).
text(robospelen_2_ingeschreven, s18, "Maar dat heb ik nu echt gedaan.").
next(robospelen_2_ingeschreven, s18, "true", s19).

move(robospelen_2_ingeschreven, s19, say).
text(robospelen_2_ingeschreven, s19, "Ik word een echte sportrobot!").
next(robospelen_2_ingeschreven, s19, "true", s20).

move(robospelen_2_ingeschreven, s20, say).
text(robospelen_2_ingeschreven, s20, "O nee!").
next(robospelen_2_ingeschreven, s20, "true", s21).

move(robospelen_2_ingeschreven, s21, say).
text(robospelen_2_ingeschreven, s21, "Alarm!").
leds(robospelen_2_ingeschreven, s21, direct, "all", "blink", ['green', 'blue', 'red', 'yellow'], 500).
next(robospelen_2_ingeschreven, s21, "true", s22).

move(robospelen_2_ingeschreven, s22, say).
text(robospelen_2_ingeschreven, s22, "Alarm!").
next(robospelen_2_ingeschreven, s22, "true", s23).

move(robospelen_2_ingeschreven, s23, say).
text(robospelen_2_ingeschreven, s23, "Nu is het geen dagdroom meer!").
next(robospelen_2_ingeschreven, s23, "true", s24).

move(robospelen_2_ingeschreven, s24, say).
text(robospelen_2_ingeschreven, s24, "Nu is het geen fantasie meer!").
next(robospelen_2_ingeschreven, s24, "true", s25).

move(robospelen_2_ingeschreven, s25, say).
text(robospelen_2_ingeschreven, s25, "Nu is het echt!").
anim(robospelen_2_ingeschreven, s25, file, "resources/gestures/arms_in_air.json").
leds(robospelen_2_ingeschreven, s25, reset).
next(robospelen_2_ingeschreven, s25, "true", s26).

move(robospelen_2_ingeschreven, s26, say).
text(robospelen_2_ingeschreven, s26, "En dat vind ik spannend!").