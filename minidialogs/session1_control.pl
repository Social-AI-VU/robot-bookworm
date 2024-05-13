%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	 Session 1: minidialogs for control condition      %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Goodbye 1			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(goodbye_1_control, [type=functional, function=goodbye]).
move(goodbye_1_control, s1, say).
text(goodbye_1_control, s1, "Zo dat was het weer voor vandaag.").
next(goodbye_1_control, s1, "true", s2).

move(goodbye_1_control, s2, say).
text(goodbye_1_control, s2, "Ik vond het fijn om je een beetje te leren kennen %first_name%.").
next(goodbye_1_control, s2, "true", s3).

move(goodbye_1_control, s3, question).
moveConfig(goodbye_1_control, s3, [type=yesno, context='answer_yesno', umVariable=goodbye1_gezellig]).
text(goodbye_1_control, s3, "Vond jij het ook gezellig?").
next(goodbye_1_control, s3, 'answer_yes', s4y).
next(goodbye_1_control, s3, 'answer_no', s4n).
next(goodbye_1_control, s3, 'answer_dontknow', s5).
next(goodbye_1_control, s3, 'fail', s5).

move(goodbye_1_control, s4y, say).
text(goodbye_1_control, s4y, "Wat fijn om te horen.").
next(goodbye_1_control, s4y, "true", s5).

move(goodbye_1_control, s4n, say).
text(goodbye_1_control, s4n, "Volgende keer probeer ik het nog gezelliger te maken.").
next(goodbye_1_control, s4n, "true", s5).

move(goodbye_1_control, s5, say).
text(goodbye_1_control, s5, "Ik vond het grappig om het met je over dromen te hebben.").
next(goodbye_1_control, s5, "true", s6).

move(goodbye_1_control, s6, say).
text(goodbye_1_control, s6, "Ik ben benieuwd waar we het de volgende keer over gaan hebben..").
next(goodbye_1_control, s6, "true", s7).

move(goodbye_1_control, s7, say).
text(goodbye_1_control, s7, "Ik neem dan trouwens ook een boek voor je mee.").
next(goodbye_1_control, s7, "true", s8).

move(goodbye_1_control, s8, say).
text(goodbye_1_control, s8, "Neem jij dan je zelfgemaakte dromentekening mee? Ik ben benieuwd naar wat je gaat tekenen!").
next(goodbye_1_control, s8, "true", s9).

move(goodbye_1_control, s9, say).
text(goodbye_1_control, s9, "Doei %first_name%").
next(goodbye_1_control, s9, "true", s10).

move(goodbye_1_control, s10, say).
audio(goodbye_1_control, s10, id, handshake_sound).
anim(goodbye_1_control, s10, id, handshake_motion).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        Narrative Dialog: Dromen part 1	   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(robot_kan_dromen, [type=narrative, thread=dromen, position=1]).

move(robot_kan_dromen, s1, say).
text(robot_kan_dromen, s1, "Trouwens, nu je toch hier bent.").
next(robot_kan_dromen, s1, "true", s2).

move(robot_kan_dromen, s2, say).
text(robot_kan_dromen, s2, "Zal ik jou eens wat bizars vertellen?").
next(robot_kan_dromen, s2, "true", s3).

move(robot_kan_dromen, s3, say).
text(robot_kan_dromen, s3, "Ik kan slapen.").
next(robot_kan_dromen, s3, "true", s4).

move(robot_kan_dromen, s4, say).
text(robot_kan_dromen, s4, "Wist je dat?").
next(robot_kan_dromen, s4, "true", s5).

move(robot_kan_dromen, s5, say).
text(robot_kan_dromen, s5, "Ik sta dan uit om mijn batterij weer op te laden.").
next(robot_kan_dromen, s5, "true", s6).

move(robot_kan_dromen, s6, say).
text(robot_kan_dromen, s6, "Als ik niet op tijd uitgezet wordt om mijn batterij op te laden, ben ik soms zo moe dat ik vanzelf uitval.").
next(robot_kan_dromen, s6, "true", s7).

move(robot_kan_dromen, s7, say).
text(robot_kan_dromen, s7, "Stel je voor, dat je zo moe bent dat je uitvalt.").
next(robot_kan_dromen, s7, "true", s8).

move(robot_kan_dromen, s8, say).
text(robot_kan_dromen, s8, "Ben jij wel eens zomaar uitgevallen? Sorry.").
next(robot_kan_dromen, s8, "true", s9).

move(robot_kan_dromen, s9, say).
text(robot_kan_dromen, s9, "In slaap gevallen zeggen jullie.").
next(robot_kan_dromen, s9, "true", s10).

move(robot_kan_dromen, s10, question).
moveConfig(robot_kan_dromen, s10, [type=yesno, context='answer_yesno', umVariable=drome_zomaar_in_slaap_gevallen]).
text(robot_kan_dromen, s10, "Ben jij wel eens zomaar midden op de dag in slaap gevallen?").
next(robot_kan_dromen, s10, "answer_yes", s11ja1).
next(robot_kan_dromen, s10, "answer_no", s11nee1).
next(robot_kan_dromen, s10, "answer_dontknow", s11yesno1).
next(robot_kan_dromen, s10, "fail", s11yesno1).

move(robot_kan_dromen, s11ja1, say).
text(robot_kan_dromen, s11ja1, "Bizar. Dat heb ik dus ook zo vaak!").
next(robot_kan_dromen, s11ja1, "true", s11yesno1).

move(robot_kan_dromen, s11nee1, say).
text(robot_kan_dromen, s11nee1, "Gelukkig maar.").
next(robot_kan_dromen, s11nee1, "true", s11yesno1).

move(robot_kan_dromen, s11yesno1, say).
text(robot_kan_dromen, s11yesno1, "Ik kan het je ook echt niet aanraden.").
next(robot_kan_dromen, s11yesno1, "true", s12).

move(robot_kan_dromen, s12, say).
text(robot_kan_dromen, s12, "En zal ik je dan nog eens iets bizars vertellen?").
next(robot_kan_dromen, s12, "true", s13).

move(robot_kan_dromen, s13, say).
text(robot_kan_dromen, s13, "Ik bedenk soms hele verhalen wanneer ik niet aansta.").
next(robot_kan_dromen, s13, "true", s14).

move(robot_kan_dromen, s14, say).
text(robot_kan_dromen, s14, "Het lijkt alsof het helemaal vanzelf gebeurt.").
next(robot_kan_dromen, s14, "true", s15).

move(robot_kan_dromen, s15, say).
text(robot_kan_dromen, s15, "En dan word ik opeens weer aangezet.").
next(robot_kan_dromen, s15, "true", s16).

move(robot_kan_dromen, s16, say).
text(robot_kan_dromen, s16, "Dan schrik ik wakker en blijkt het allemaal in mijn hoofd gebeurd te zijn.").
next(robot_kan_dromen, s16, "true", s17).

move(robot_kan_dromen, s17, say).
text(robot_kan_dromen, s17, "Misschien weet je waar ik het over heb.").
next(robot_kan_dromen, s17, "true", s18).

move(robot_kan_dromen, s18, question).
moveConfig(robot_kan_dromen, s18, [type=input, context="dromen_dromen_hoe_heet", options=['Dromen'], fast=yes, inputModality=[speech=1], umVariable=dromen_hoe_heet]).
text(robot_kan_dromen, s18, "Hoe heet dat, wanneer je slaapt en je van alles meemaakt en ineens wordt je wakker?"). 
next(robot_kan_dromen, s18, "success", s21goed1).
next(robot_kan_dromen, s18, "fail", s21fout1).

move(robot_kan_dromen, s21fout1, say).
text(robot_kan_dromen, s21fout1, "Ik heb het dus even opgezocht op wikipedia. Dit heet dromen!"). 
next(robot_kan_dromen, s21fout1, "true", s22).

move(robot_kan_dromen, s21goed1, say).
text(robot_kan_dromen, s21goed1, "Ik heb het dus even opgezocht op wikipedia. Inderdaad dromen. Bizar.").
next(robot_kan_dromen, s21goed1, "true", s22).

move(robot_kan_dromen, s22, say).
text(robot_kan_dromen, s22, "Een droom.").
next(robot_kan_dromen, s22, "true", s23).

move(robot_kan_dromen, s23, question).
moveConfig(robot_kan_dromen, s23, [type=yesno, context='answer_yesno', umVariable=dromen_herinnering]).
text(robot_kan_dromen, s23, "Herinner jij nog een van je dromen, %first_name% ?").
next(robot_kan_dromen, s23, "answer_yes", s24ja1).
next(robot_kan_dromen, s23, "answer_no", s24nee1).
next(robot_kan_dromen, s23, "answer_dontknow", s24nee1).
next(robot_kan_dromen, s23, "fail", s24nee1).

move(robot_kan_dromen, s24ja1, say).
text(robot_kan_dromen, s24ja1, "Oh wat bizar interessant!").

move(robot_kan_dromen, s24nee1, say).
text(robot_kan_dromen, s24nee1, "Dat heb ik ook soms!").
next(robot_kan_dromen, s24nee1, "true", s24nee2).

move(robot_kan_dromen, s24nee2, say).
text(robot_kan_dromen, s24nee2, "Dan droom je iets en daarna is het weg!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        Narrative Dialog: Dromen part 2	   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(droom_op_bestelling, [type=narrative, thread=dromen, position=2]).

move(droom_op_bestelling, s1, say).
text(droom_op_bestelling, s1, "Weet je wat gek is?").
next(droom_op_bestelling, s1, "true", s2).

move(droom_op_bestelling, s2, say).
text(droom_op_bestelling, s2, "Vannacht toen ik uit stond").
next(droom_op_bestelling, s2, "true", s3).

move(droom_op_bestelling, s3, say).
text(droom_op_bestelling, s3, "Geen stroom kreeg en geen licht gaf").
next(droom_op_bestelling, s3, "true", s4).

move(droom_op_bestelling, s4, say).
text(droom_op_bestelling, s4, "Leek het alsof ik ergens was").
next(droom_op_bestelling, s4, "true", s5).

move(droom_op_bestelling, s5, say).
text(droom_op_bestelling, s5, "Waar ik nog nooit eerder was").
next(droom_op_bestelling, s5, "true", s6).

move(droom_op_bestelling, s6, say).
text(droom_op_bestelling, s6, "Maar ik was er wel in mijn hoofd").
next(droom_op_bestelling, s6, "true", s7).

move(droom_op_bestelling, s7, say).
text(droom_op_bestelling, s7, "Ik droomde dat ik op een leeg grasveld stond").
next(droom_op_bestelling, s7, "true", s8).

move(droom_op_bestelling, s8, say).
text(droom_op_bestelling, s8, "Ik droomde wel maar er gebeurde niets").
next(droom_op_bestelling, s8, "true", s9).

move(droom_op_bestelling, s9, say).
text(droom_op_bestelling, s9, "Ik zou graag willen dat er iets zou gebeuren").
next(droom_op_bestelling, s9, "true", s10).

move(droom_op_bestelling, s10, say).
text(droom_op_bestelling, s10, "Misschien kan jij mij helpen een keer te dromen").
next(droom_op_bestelling, s10, "true", s11).

move(droom_op_bestelling, s11, say).
text(droom_op_bestelling, s11, "Zodat wanneer ik slaap").
next(droom_op_bestelling, s11, "true", s12).

move(droom_op_bestelling, s12, say).
text(droom_op_bestelling, s12, "Ik echt een keer iets meemaak").
next(droom_op_bestelling, s12, "true", s13).

move(droom_op_bestelling, s13, continuator).
next(droom_op_bestelling, s13, [[umVariable=dromen_herinnering, filter=green, values=["answer_yes"]]], s14herinnert_droom1).
next(droom_op_bestelling, s13, "true", s14herinnert_geen_droom1).

move(droom_op_bestelling, s14herinnert_droom1, say).
text(droom_op_bestelling, s14herinnert_droom1, "Net zei je dat je wel eens dromen onthield").
next(droom_op_bestelling, s14herinnert_droom1, "true", s14herinnert_droom2).

move(droom_op_bestelling, s14herinnert_droom2, question).
moveConfig(droom_op_bestelling, s14herinnert_droom2, [type=yesno, context='answer_yesno']).
text(droom_op_bestelling, s14herinnert_droom2, "Wil je me nog een droom vertellen?").
next(droom_op_bestelling, s14herinnert_droom2, "answer_yes", s14vraag_droom1).
next(droom_op_bestelling, s14herinnert_droom2, "answer_no", s14got_no_droom1).
next(droom_op_bestelling, s14herinnert_droom2, "answer_dontknow", s14got_no_droom1).
next(droom_op_bestelling, s14herinnert_droom2, "fail", s14got_no_droom1).

move(droom_op_bestelling, s14herinnert_geen_droom1, say).
text(droom_op_bestelling, s14herinnert_geen_droom1, "Je zei dat je geen dromen onthoud. Misschien kun je je fantasie gebruiken om een droom te verzinnen.").
next(droom_op_bestelling, s14herinnert_geen_droom1, "true", s14herinnert_geen_droom2).

move(droom_op_bestelling, s14herinnert_geen_droom2, question).
moveConfig(droom_op_bestelling, s14herinnert_geen_droom2, [type=yesno, context='answer_yesno']).
text(droom_op_bestelling, s14herinnert_geen_droom2, "Zou je voor mij een droom kunnen verzinnen?").
next(droom_op_bestelling, s14herinnert_geen_droom2, "answer_yes", s14vraag_droom1).
next(droom_op_bestelling, s14herinnert_geen_droom2, "answer_no", s14got_no_droom1).
next(droom_op_bestelling, s14herinnert_geen_droom2, "answer_dontknow", s14got_no_droom1).
next(droom_op_bestelling, s14herinnert_geen_droom2, "fail", s14got_no_droom1).

move(droom_op_bestelling, s14vraag_droom1, question).
moveConfig(droom_op_bestelling, s14vraag_droom1, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=dromen_droom_kind]).
text(droom_op_bestelling, s14vraag_droom1, "Vertel maar over je droom.").
next(droom_op_bestelling, s14vraag_droom1, "success", s14got_droom1).
next(droom_op_bestelling, s14vraag_droom1, "fail", s14got_no_droom1).

move(droom_op_bestelling, s14got_droom1, say).
text(droom_op_bestelling, s14got_droom1, "Die droom is echt te gek.").
next(droom_op_bestelling, s14got_droom1, "true", s15).

move(droom_op_bestelling, s14got_no_droom1, say).
text(droom_op_bestelling, s14got_no_droom1, "Geeft niets.").
next(droom_op_bestelling, s14got_no_droom1, "true", s14got_no_droom2).

move(droom_op_bestelling, s14got_no_droom2, say).
text(droom_op_bestelling, s14got_no_droom2, "Dan maken we samen een droom.").
next(droom_op_bestelling, s14got_no_droom2, "true", s15).

move(droom_op_bestelling, s15, say).
text(droom_op_bestelling, s15, "In een droom kan dus echt vanalles.").
next(droom_op_bestelling, s15, "true", s16).

move(droom_op_bestelling, s16, say).
text(droom_op_bestelling, s16, "Ik zou in mijn dromen wel iets heel goed willen kunnen.").
next(droom_op_bestelling, s16, "true", s17).

move(droom_op_bestelling, s17, say).
text(droom_op_bestelling, s17, "Als een sportrobot.").
next(droom_op_bestelling, s17, "true", s21).

move(droom_op_bestelling, s21, say).
text(droom_op_bestelling, s21, "Bijvoorbeeld snel vliegen").
leds(droom_op_bestelling, s21, direct, ['FaceLeds'], ['green']).
next(droom_op_bestelling, s21, "true", s22).

move(droom_op_bestelling, s22, say).
text(droom_op_bestelling, s22, "Of waterdicht kunnen zwemmen").
leds(droom_op_bestelling, s22, direct, ['FaceLeds'], ['blue']).
next(droom_op_bestelling, s22, "true", s23).

move(droom_op_bestelling, s23, say).
text(droom_op_bestelling, s23, "Of randendsnel racen").
leds(droom_op_bestelling, s23, direct, "eyes", "alternate", ['red', 'purple'], 500).
next(droom_op_bestelling, s23, "true", s24).

move(droom_op_bestelling, s24, say).
text(droom_op_bestelling, s24, "Kies maar.").
next(droom_op_bestelling, s24, "true", s25).

move(droom_op_bestelling, s25, say).
text(droom_op_bestelling, s25, "Over wat zou ik moeten dromen?").
leds(droom_op_bestelling, s25, reset).
next(droom_op_bestelling, s25, "true", s26).

move(droom_op_bestelling, s26, question).
moveConfig(droom_op_bestelling, s26, [type=input, context="dromen_vliegen_zwemmen_racen", options=['vliegen', 'zwemmen', 'racen'], fast=yes, umVariable=dromen_vlieg_zwem_race]).
text(droom_op_bestelling, s26, "Vliegen, zwemmen of racen?").
next(droom_op_bestelling, s26, "vliegen", s27vliegen1).
next(droom_op_bestelling, s26, "zwemmen", s27zwemmen1).
next(droom_op_bestelling, s26, "racen", s27racen1).
next(droom_op_bestelling, s26, "fail", s27fail1).

move(droom_op_bestelling, s27vliegen1, say).
text(droom_op_bestelling, s27vliegen1, "Vliegen, te gek!").
leds(droom_op_bestelling, s27vliegen1, direct, ['FaceLeds'], ['green']).
next(droom_op_bestelling, s27vliegen1, "true", s27vliegen2).

move(droom_op_bestelling, s27vliegen2, question).
moveConfig(droom_op_bestelling, s27vliegen2, [type=input, context="dromen_snel_rustig", options=['snel', 'rustig'], fast=yes, umVariable=dromen_snel_rustig_vl]).
text(droom_op_bestelling, s27vliegen2, "Zal ik snel vliegen of rustig aan?").
next(droom_op_bestelling, s27vliegen2, "snel", s27snel_vl1).
next(droom_op_bestelling, s27vliegen2, "rustig", s27rustig_vl1).
next(droom_op_bestelling, s27vliegen2, "fail", s27rustig_vl1).

move(droom_op_bestelling, s27snel_vl1, say).
text(droom_op_bestelling, s27snel_vl1, "Ja!").
next(droom_op_bestelling, s27snel_vl1, "true", s27snel_vl2).

move(droom_op_bestelling, s27snel_vl2, say).
text(droom_op_bestelling, s27snel_vl2, "Snel snel snel!").
next(droom_op_bestelling, s27snel_vl2, "true", s27vliegen21).

move(droom_op_bestelling, s27rustig_vl1, say).
text(droom_op_bestelling, s27rustig_vl1, "Rustig aan, tijd zat.").
next(droom_op_bestelling, s27rustig_vl1, "true", s27rustig_vl2).

move(droom_op_bestelling, s27rustig_vl2, say).
text(droom_op_bestelling, s27rustig_vl2, "Genieten van het uitzicht.").
next(droom_op_bestelling, s27rustig_vl2, "true", s27vliegen21).

move(droom_op_bestelling, s27vliegen21, question).
moveConfig(droom_op_bestelling, s27vliegen21, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=dromen_locatie_vl]).
text(droom_op_bestelling, s27vliegen21, "En naar welk land zal ik vliegen?").
leds(droom_op_bestelling, s27vliegen21, reset).
next(droom_op_bestelling, s27vliegen21, "success", s27locatie1).
next(droom_op_bestelling, s27vliegen21, "fail", s27fail_locatie1).

move(droom_op_bestelling, s27zwemmen1, say).
text(droom_op_bestelling, s27zwemmen1, "Zwemmen, bizar!").
leds(droom_op_bestelling, s27zwemmen1, direct, ['FaceLeds'], ['blue']).
next(droom_op_bestelling, s27zwemmen1, "true", s27zwemmen2).

move(droom_op_bestelling, s27zwemmen2, say).
text(droom_op_bestelling, s27zwemmen2, "Kletsnat.").
next(droom_op_bestelling, s27zwemmen2, "true", s27zwemmen3).

move(droom_op_bestelling, s27zwemmen3, question).
moveConfig(droom_op_bestelling, s27zwemmen3, [type=input, context="dromen_snel_rustig", options=['snel', 'rustig'], fast=yes, umVariable=dromen_snel_rustig_zw]).
text(droom_op_bestelling, s27zwemmen3, "Zal ik snel zwemmen of langzaam gaan?").
next(droom_op_bestelling, s27zwemmen3, "snel", s27snel_zw1).
next(droom_op_bestelling, s27zwemmen3, "rustig", s27rustig_zw1).
next(droom_op_bestelling, s27zwemmen3, "fail", s27rustig_zw1).

move(droom_op_bestelling, s27snel_zw1, say).
text(droom_op_bestelling, s27snel_zw1, "Ja!").
next(droom_op_bestelling, s27snel_zw1, "true", s27snel_zw2).

move(droom_op_bestelling, s27snel_zw2, say).
text(droom_op_bestelling, s27snel_zw2, "Speedboot %robot_name%!").
next(droom_op_bestelling, s27snel_zw2, "true", s27zwemmen21).

move(droom_op_bestelling, s27rustig_zw1, say).
text(droom_op_bestelling, s27rustig_zw1, "Rustig aan, tijd zat.").
next(droom_op_bestelling, s27rustig_zw1, "true", s27rustig_zw2).

move(droom_op_bestelling, s27rustig_zw2, say).
text(droom_op_bestelling, s27rustig_zw2, "Beetje snorkelen, je weet zelf.").
next(droom_op_bestelling, s27rustig_zw2, "true", s27zwemmen21).

move(droom_op_bestelling, s27zwemmen21, question).
moveConfig(droom_op_bestelling, s27zwemmen21, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=dromen_locatie_zw]).
text(droom_op_bestelling, s27zwemmen21, "En naar welk land zal ik zwemmen?").
leds(droom_op_bestelling, s27zwemmen21, reset).
next(droom_op_bestelling, s27zwemmen21, "success", s27locatie1).
next(droom_op_bestelling, s27zwemmen21, "fail", s27fail_locatie1).

move(droom_op_bestelling, s27racen1, say).
text(droom_op_bestelling, s27racen1, "Racen als een race-auto.").
leds(droom_op_bestelling, s27racen1, direct, "eyes", "alternate", ['red', 'purple'], 500).
next(droom_op_bestelling, s27racen1, "true", s27racen2).

move(droom_op_bestelling, s27racen2, say).
text(droom_op_bestelling, s27racen2, "Wielen aan mijn enkels en knieën.").
next(droom_op_bestelling, s27racen2, "true", s27racen3).

move(droom_op_bestelling, s27racen3, question).
moveConfig(droom_op_bestelling, s27racen3, [type=input, context="dromen_snel_rustig", options=['snel', 'rustig'], fast=yes, umVariable=dromen_snel_rustig_rc]).
text(droom_op_bestelling, s27racen3, "Zal ik snel of rustig rijden?").
next(droom_op_bestelling, s27racen3, "snel", s27snel_rc1).
next(droom_op_bestelling, s27racen3, "rustig", s27rustig_rc1).
next(droom_op_bestelling, s27racen3, "fail", s27rustig_rc1).

move(droom_op_bestelling, s27snel_rc1, say).
text(droom_op_bestelling, s27snel_rc1, "Ja!").
next(droom_op_bestelling, s27snel_rc1, "true", s27snel_rc2).

move(droom_op_bestelling, s27snel_rc2, say).
text(droom_op_bestelling, s27snel_rc2, "Vol door de bocht, bizar.").
next(droom_op_bestelling, s27snel_rc2, "true", s27racen21).

move(droom_op_bestelling, s27rustig_rc1, say).
text(droom_op_bestelling, s27rustig_rc1, "Ja precies, kalm aan.").
next(droom_op_bestelling, s27rustig_rc1, "true", s27rustig_rc2).

move(droom_op_bestelling, s27rustig_rc2, say).
text(droom_op_bestelling, s27rustig_rc2, "Ik heb ook helemaal geen rijbewijs").
next(droom_op_bestelling, s27rustig_rc2, "true", s27racen21).

move(droom_op_bestelling, s27racen21, question).
moveConfig(droom_op_bestelling, s27racen21, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=dromen_locatie_rc]).
text(droom_op_bestelling, s27racen21, "En naar welk land zal ik racen?").
leds(droom_op_bestelling, s27racen21, reset).
next(droom_op_bestelling, s27racen21, "success", s27locatie1).
next(droom_op_bestelling, s27racen21, "fail", s27fail_locatie1).

move(droom_op_bestelling, s27fail_locatie1, say).
text(droom_op_bestelling, s27fail_locatie1, "Ik heb zin om naar Frankrijk te gaan.").
next(droom_op_bestelling, s27fail_locatie1, "true", s27fail_locatie2).

move(droom_op_bestelling, s27fail_locatie2, say).
text(droom_op_bestelling, s27fail_locatie2, "Mike heeft me verteld dat het daar supermooi is").
next(droom_op_bestelling, s27fail_locatie2, "true", s27locatie1).

move(droom_op_bestelling, s27locatie1, say).
text(droom_op_bestelling, s27locatie1, "Ik ben daar nog nooit geweest.").
next(droom_op_bestelling, s27locatie1, "true", s27locatie2).

move(droom_op_bestelling, s27locatie2, say).
text(droom_op_bestelling, s27locatie2, "Ik weet helemaal niet wat daar te doen is.").
next(droom_op_bestelling, s27locatie2, "true", s27locatie3).

move(droom_op_bestelling, s27locatie3, question).
moveConfig(droom_op_bestelling, s27locatie3, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=dromen_tedoen_locatie]).
text(droom_op_bestelling, s27locatie3, "Wat zou jij gaan doen?").
next(droom_op_bestelling, s27locatie3, "success", s27plan_locatie1).
next(droom_op_bestelling, s27locatie3, "fail", s27geen_plan_locatie1).

move(droom_op_bestelling, s27plan_locatie1, say).
text(droom_op_bestelling, s27plan_locatie1, "Wat een goed idee.").
next(droom_op_bestelling, s27plan_locatie1, "true", s27plan_locatie2).

move(droom_op_bestelling, s27plan_locatie2, say).
text(droom_op_bestelling, s27plan_locatie2, "Ik sla het gelijk op.").
next(droom_op_bestelling, s27plan_locatie2, "true", s27plan_locatie3).

move(droom_op_bestelling, s27plan_locatie3, say).
text(droom_op_bestelling, s27plan_locatie3, "seeving, seeving.").
next(droom_op_bestelling, s27plan_locatie3, "true", s27plan_locatie4).

move(droom_op_bestelling, s27plan_locatie4, say).
text(droom_op_bestelling, s27plan_locatie4, "Nog steeds seeving.").
next(droom_op_bestelling, s27plan_locatie4, "true", s28).

move(droom_op_bestelling, s27geen_plan_locatie1, say).
text(droom_op_bestelling, s27geen_plan_locatie1, "Ik bedenk wel wat als ik aankom!").
next(droom_op_bestelling, s27geen_plan_locatie1, "true", s28).

move(droom_op_bestelling, s28, say).
anim(droom_op_bestelling, s28, file, "resources/gestures/bow.json").
next(droom_op_bestelling, s28, "true", s29).

move(droom_op_bestelling, s29, question).
moveConfig(droom_op_bestelling, s29, [type=yesno, context='answer_yesno', umVariable=dromen_raars_toevoegen]).
text(droom_op_bestelling, s29, "Zou je nog iets heel raars willen toevoegen aan deze droom, ja of nee?").
next(droom_op_bestelling, s29, "answer_yes", s30ja_toev1).
next(droom_op_bestelling, s29, "answer_no", s30nee_toev1).
next(droom_op_bestelling, s29, "answer_dontknow", s30nee_toev1).
next(droom_op_bestelling, s29, "fail", s30nee_toev1).

move(droom_op_bestelling, s30ja_toev1, say).
text(droom_op_bestelling, s30ja_toev1, "Oké, oké.").
next(droom_op_bestelling, s30ja_toev1, "true", s30ja_toev2).

move(droom_op_bestelling, s30ja_toev2, say).
text(droom_op_bestelling, s30ja_toev2, "Kom maar op!").
next(droom_op_bestelling, s30ja_toev2, "true", s30ja_toev3).

move(droom_op_bestelling, s30ja_toev3, question).
moveConfig(droom_op_bestelling, s30ja_toev3, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=bizarre_toevoeging]).
text(droom_op_bestelling, s30ja_toev3, "Wat zou je nog meer willen toevoegen aan deze droom?").
next(droom_op_bestelling, s30ja_toev3, "success", s30toegevoegd1).
next(droom_op_bestelling, s30ja_toev3, "fail", s30nee_toev1).

move(droom_op_bestelling, s30toegevoegd1, say).
text(droom_op_bestelling, s30toegevoegd1, "Bizar!").
next(droom_op_bestelling, s30toegevoegd1, "true", s30toegevoegd2).

move(droom_op_bestelling, s30toegevoegd2, question).
moveConfig(droom_op_bestelling, s30toegevoegd2, [type=yesno, context='answer_yesno', umVariable=dromen_raars_toevoegen_2]).
text(droom_op_bestelling, s30toegevoegd2, "Wil je nog meer toevoegen?").
next(droom_op_bestelling, s30toegevoegd2, "answer_yes", s30ja_toev_21).
next(droom_op_bestelling, s30toegevoegd2, "answer_no", s30nee_toev1).
next(droom_op_bestelling, s30toegevoegd2, "answer_dontknow", s30nee_toev1).
next(droom_op_bestelling, s30toegevoegd2, "fail", s30nee_toev1).

move(droom_op_bestelling, s30ja_toev_21, question).
moveConfig(droom_op_bestelling, s30ja_toev_21, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=bizarre_toevoeging_2]).
text(droom_op_bestelling, s30ja_toev_21, "Wat dan?").
next(droom_op_bestelling, s30ja_toev_21, "success", s30toegevoegd_21).
next(droom_op_bestelling, s30ja_toev_21, "fail", s30nee_toev1).

move(droom_op_bestelling, s30toegevoegd_21, say).
text(droom_op_bestelling, s30toegevoegd_21, "Oke!").
next(droom_op_bestelling, s30toegevoegd_21, "true", s30toegevoegd_22).

move(droom_op_bestelling, s30toegevoegd_22, say).
text(droom_op_bestelling, s30toegevoegd_22, "Volgens mij hebben we nu een vrije gekke droom.").
next(droom_op_bestelling, s30toegevoegd_22, "true", s31).

move(droom_op_bestelling, s30nee_toev1, say).
text(droom_op_bestelling, s30nee_toev1, "Nee precies").
next(droom_op_bestelling, s30nee_toev1, "true", s30nee_toev2).

move(droom_op_bestelling, s30nee_toev2, say).
text(droom_op_bestelling, s30nee_toev2, "volgens mij is onze droom bizar genoeg zo.").
next(droom_op_bestelling, s30nee_toev2, "true", s31).

move(droom_op_bestelling, s31, say).
text(droom_op_bestelling, s31, "Ik hoop dat ik deze droom de volgende keer kan dromen.").
next(droom_op_bestelling, s31, "true", s31a).

move(droom_op_bestelling, s32, say).
text(droom_op_bestelling, s32, "En dat ik wakker wordt met een spannend avontuur in mijn %robot_name% hoofd.").
next(droom_op_bestelling, s32, "true", s33).

move(droom_op_bestelling, s33a, say).
text(droom_op_bestelling, s33a, "Ik heb trouwens een goed idee. Zou jij op het tekenvel dat hier ligt deze week een tekening over een bizarre droom kunnen maken? Die mag je mee naar huis nemen. Dan kan je hem volgende keer meenemen naar ons gesprek. Ik ben benieuwd naar wat je zal maken!").
next(droom_op_bestelling, s33a, "true", s33).

move(droom_op_bestelling, s33, say).
text(droom_op_bestelling, s33, "Doe je handen eens in de lucht.").
next(droom_op_bestelling, s33, "true", s34).

move(droom_op_bestelling, s34, say).
anim(droom_op_bestelling, s34, file, "resources/gestures/arms_in_air.json").
leds(droom_op_bestelling, s34, direct, "all", "blink", ['yellow', 'purple', 'orange', 'blue', 'white', 'red'], 500).
next(droom_op_bestelling, s34, "true", s35).

move(droom_op_bestelling, s35, say).
text(droom_op_bestelling, s35, "Zo.").
next(droom_op_bestelling, s35, "true", s36).

move(droom_op_bestelling, s36, say).
text(droom_op_bestelling, s36, "Op deze manier kan ik proberen vanavond in te loggen in jouw droom.").
leds(droom_op_bestelling, s36, reset).
next(droom_op_bestelling, s36, "true", s37).

move(droom_op_bestelling, s37, say).
text(droom_op_bestelling, s37, "Als het goed is krijg je vannacht, als je droomt").
next(droom_op_bestelling, s37, "true", s38).

move(droom_op_bestelling, s38, say).
text(droom_op_bestelling, s38, "een zogenaamde pop-up te zien in jouw droom.").
next(droom_op_bestelling, s38, "true", s39).

move(droom_op_bestelling, s39, say).
text(droom_op_bestelling, s39, "Daarin staat:").
next(droom_op_bestelling, s39, "true", s40).

move(droom_op_bestelling, s40, say).
text(droom_op_bestelling, s40, "%robot_name% probeert in te loggen in uw droom.").
next(droom_op_bestelling, s40, "true", s41).

move(droom_op_bestelling, s41, say).
text(droom_op_bestelling, s41, "Geeft u hier toestemming voor?").
next(droom_op_bestelling, s41, "true", s42).

move(droom_op_bestelling, s42, say).
text(droom_op_bestelling, s42, "Als je dan gewoon in je droom op OK klikt").
next(droom_op_bestelling, s42, "true", s43).

move(droom_op_bestelling, s43, say).
text(droom_op_bestelling, s43, "dan komt het allemaal goed.").