%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	 Session 3: minidialogs for control condition      %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        Narrative Dialog: Dromen part 4   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(dromen_achtbaan, [type=narrative, thread=dromen, position=4]).

move(dromen_achtbaan, s1, say).
text(dromen_achtbaan, s1, "Het uitkiezen van alle boeken zit echt in mijn hoofd.").
next(dromen_achtbaan, s1, "true", s2).

move(dromen_achtbaan, s2, say).
text(dromen_achtbaan, s2, "Ik kan aan bijna niets anders meer denken!").
next(dromen_achtbaan, s2, "true", s3).

move(dromen_achtbaan, s3, say).
text(dromen_achtbaan, s3, "Het is echt bizar!").
next(dromen_achtbaan, s3, "true", s4).

move(dromen_achtbaan, s4, say).
text(dromen_achtbaan, s4, "Ik heb er vannacht ook weer over moeten dromen.").
next(dromen_achtbaan, s4, "true", s5).

move(dromen_achtbaan, s5, question).
moveConfig(dromen_achtbaan, s5, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=droom_3_vannacht]).
text(dromen_achtbaan, s5, "Waarover heb jij vannacht gedroomd?").
next(dromen_achtbaan, s5, "success", s6got_answer_dv1).
next(dromen_achtbaan, s5, "fail", s6got_no_answer_dv1).

move(dromen_achtbaan, s6got_answer_dv1, say).
text(dromen_achtbaan, s6got_answer_dv1, "Dat is interessant.").
next(dromen_achtbaan, s6got_answer_dv1, "true", s6got_answer_dv2).

move(dromen_achtbaan, s6got_answer_dv2, say).
text(dromen_achtbaan, s6got_answer_dv2, "Ik zal je over mijn droom vertellen.").
next(dromen_achtbaan, s6got_answer_dv2, "true", s7).

move(dromen_achtbaan, s6got_no_answer_dv1, say).
text(dromen_achtbaan, s6got_no_answer_dv1, "Soms weet ik het ook niet meer.").
next(dromen_achtbaan, s6got_no_answer_dv1, "true", s6got_no_answer_dv2).

move(dromen_achtbaan, s6got_no_answer_dv2, say).
text(dromen_achtbaan, s6got_no_answer_dv2, "Maar dit keer wel!").
next(dromen_achtbaan, s6got_no_answer_dv2, "true", s7).

move(dromen_achtbaan, s7, say).
text(dromen_achtbaan, s7, "Vannacht droomde ik heel erg veel tegelijkertijd.").
next(dromen_achtbaan, s7, "true", s8).

move(dromen_achtbaan, s8, say).
text(dromen_achtbaan, s8, "Het was een hele wilde droom!").
next(dromen_achtbaan, s8, "true", s9).

move(dromen_achtbaan, s9, say).
text(dromen_achtbaan, s9, "Ik zat in een achtbaan.").
next(dromen_achtbaan, s9, "true", s10).

move(dromen_achtbaan, s10, say).
text(dromen_achtbaan, s10, "De achtbaan was helemaal geel.").
next(dromen_achtbaan, s10, "true", s12).

move(dromen_achtbaan, s12, say).
text(dromen_achtbaan, s12, "Het karretje van de achtbaan had een stuur en achter het stuur zat jij").
next(dromen_achtbaan, s12, "true", s13).

move(dromen_achtbaan, s13, say).
text(dromen_achtbaan, s13, "Er was een grote splitsing in de achtbaan en je stuurde naar links").
next(dromen_achtbaan, s13, "true", s14).

move(dromen_achtbaan, s14, say).
text(dromen_achtbaan, s14, "Toen reden langs een beeldscherm waarop onze ontmoeting te zien was").
next(dromen_achtbaan, s14, "true", s15).

move(dromen_achtbaan, s15, say).
text(dromen_achtbaan, s15, "Wat een fijne herinnering was dat zeg, toen kenden we elkaar nog helemaal niet zo goed als nu!").
next(dromen_achtbaan, s15, "true", s16).

move(dromen_achtbaan, s16, say).
text(dromen_achtbaan, s16, "Jij zat tegenover me").
next(dromen_achtbaan, s16, "true", s17).

move(dromen_achtbaan, s17, say).
text(dromen_achtbaan, s17, "En ik stond hier").
next(dromen_achtbaan, s17, "true", s18).

move(dromen_achtbaan, s18, say).
text(dromen_achtbaan, s18, "Eigenlijk precies zoals nu behalve terug in de tijd").
next(dromen_achtbaan, s18, "true", s19).

move(dromen_achtbaan, s19, say).
text(dromen_achtbaan, s19, "En in mijn droom had jij een bizar hoedje op").
next(dromen_achtbaan, s19, "true", s20).

move(dromen_achtbaan, s20, say).
text(dromen_achtbaan, s20, "En we keken elkaar aan.").
next(dromen_achtbaan, s20, "true", s21).

move(dromen_achtbaan, s21, say).
text(dromen_achtbaan, s21, "Daarna ging de achtbaan recht omhoog").
next(dromen_achtbaan, s21, "true", s22).

move(dromen_achtbaan, s22, continuator).
next(dromen_achtbaan, s22, [[umVariable=dromen_vlieg_zwem_race, filter=green, values=["vliegen"]], [expCondition=memory]], s23vliegen).
next(dromen_achtbaan, s22, [[umVariable=dromen_vlieg_zwem_race, filter=green, values=["zwemmen"]], [expCondition=memory]], s23zwemmen).
next(dromen_achtbaan, s22, [[umVariable=dromen_vlieg_zwem_race, filter=green, values=["racen"]], [expCondition=memory]], s23racen).
next(dromen_achtbaan, s22, [[expCondition=control]], s23f).
next(dromen_achtbaan, s22, "true", s24).

move(dromen_achtbaan, s23vliegen, say).
text(dromen_achtbaan, s23vliegen, "En vlogen we zo, zoals je een tijdje geleden koos, door de lucht.").
next(dromen_achtbaan, s23vliegen, "true", s24).

move(dromen_achtbaan, s23zwemmen, say).
text(dromen_achtbaan, s23zwemmen, "En plonsten we in het water om, zoals je een tijdje geleden koos, te gaan zwemmen.").
next(dromen_achtbaan, s23zwemmen, "true", s24).

move(dromen_achtbaan, s23racen, say).
text(dromen_achtbaan, s23racen, "En scheurden we zo, zoals je een tijdje geleden koos, de race baan op.").
next(dromen_achtbaan, s23racen, "true", s24).

move(dromen_achtbaan, s23f, say).
text(dromen_achtbaan, s23f, "Daarna ging de achtbaan recht omlaag!").
next(dromen_achtbaan, s23f, "true", s24).

move(dromen_achtbaan, s24, say).
text(dromen_achtbaan, s24, "Het was een droom dus ik liep niet vast").
next(dromen_achtbaan, s24, "true", s25).

move(dromen_achtbaan, s25, say).
text(dromen_achtbaan, s25, "En er was weer een groot scherm").
next(dromen_achtbaan, s25, "true", s26).

move(dromen_achtbaan, s26, say).
text(dromen_achtbaan, s26, "Daarop zag ik een rò hze bos!").
next(dromen_achtbaan, s26, "true", s27).

move(dromen_achtbaan, s27, say).
text(dromen_achtbaan, s27, "We liepen samen over het pad").
next(dromen_achtbaan, s27, "true", s28).

move(dromen_achtbaan, s28, say).
text(dromen_achtbaan, s28, "Toen ging de achtbaan dwars door het beeldscherm heen").
next(dromen_achtbaan, s28, "true", s29).

move(dromen_achtbaan, s29, say).
text(dromen_achtbaan, s29, "Vlak langs ons heen en zig zag door de rò hze bomen").
next(dromen_achtbaan, s29, "true", s30).

move(dromen_achtbaan, s30, say).
text(dromen_achtbaan, s30, "Naar het laatste beeldscherm").
next(dromen_achtbaan, s30, "true", s31).

move(dromen_achtbaan, s31, say).
text(dromen_achtbaan, s31, "Maar dat is geen herinnering!").
next(dromen_achtbaan, s31, "true", s32).

move(dromen_achtbaan, s32, say).
text(dromen_achtbaan, s32, "Dat ben ik in de toekomst!").
next(dromen_achtbaan, s32, "true", s33).

move(dromen_achtbaan, s33, say).
text(dromen_achtbaan, s33, "Het is bizar").
next(dromen_achtbaan, s33, "true", s34).

move(dromen_achtbaan, s34, say).
text(dromen_achtbaan, s34, "En toen klonk er een grote aftel klok").
next(dromen_achtbaan, s34, "true", s35).

move(dromen_achtbaan, s35, say).
text(dromen_achtbaan, s35, "Vlak voordat de klok was afgeteld was de droom voorbij").
next(dromen_achtbaan, s35, "true", s36).

move(dromen_achtbaan, s36, question).
moveConfig(dromen_achtbaan, s36, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(dromen_achtbaan, s36, "Wat vind jij van deze bizarre droom?").
next(dromen_achtbaan, s36, "success", s37).
next(dromen_achtbaan, s36, "fail", s37f).

move(dromen_achtbaan, s37, say).
text(dromen_achtbaan, s37, "Nou, ik ook. Precies.").

move(dromen_achtbaan, s37f, say).
text(dromen_achtbaan, s37f, "Ik ben er stil van.").


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        Chitchat: Youtube filmpjes 1/2 	   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(youtubefilmpjes, [type=chitchat, theme=youtubefilmpjes, topic=youtube]).

move(youtubefilmpjes, s1, say).
text(youtubefilmpjes, s1, "Trouwens, %first_name% ,").
next(youtubefilmpjes, s1, "true", s2).

move(youtubefilmpjes, s2, question).
moveConfig(youtubefilmpjes, s2, [type=yesno, context='answer_yesno', umVariable=youtube_kijken]).
text(youtubefilmpjes, s2, "Kijk jij ook graag filmpjes op YouTube?").
next(youtubefilmpjes, s2, "answer_yes", s3ja1).
next(youtubefilmpjes, s2, "answer_no", s3nee1).
next(youtubefilmpjes, s2, "fail", s3fail1).
next(youtubefilmpjes, s2, "answer_dontknow", s3fail1).

move(youtubefilmpjes, s3ja1, say).
text(youtubefilmpjes, s3ja1, "Cool!").
next(youtubefilmpjes, s3ja1, "true", s3ja2).

move(youtubefilmpjes, s3ja2, question).
moveConfig(youtubefilmpjes, s3ja2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=wat_voor_youtube]).
text(youtubefilmpjes, s3ja2, "Wat voor video's kijk jij het liefst?").
next(youtubefilmpjes, s3ja2, "success", s3got_answer_vid1).
next(youtubefilmpjes, s3ja2, "fail", s3fail1).

move(youtubefilmpjes, s3got_answer_vid1, say).
text(youtubefilmpjes, s3got_answer_vid1, "Wauw!").
next(youtubefilmpjes, s3got_answer_vid1, "true", s3got_answer_vid2).

move(youtubefilmpjes, s3got_answer_vid2, say).
text(youtubefilmpjes, s3got_answer_vid2, "Dat klinkt leuk.").
next(youtubefilmpjes, s3got_answer_vid2, "true", s3got_answer_vid3).

move(youtubefilmpjes, s3got_answer_vid3, say).
text(youtubefilmpjes, s3got_answer_vid3, "Ik zal ook eens zoiets opzoeken.").
next(youtubefilmpjes, s3got_answer_vid3, "true", s3got_answer_vid4).

move(youtubefilmpjes, s3got_answer_vid4, question).
moveConfig(youtubefilmpjes, s3got_answer_vid4, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=hoezo_youtube]).
text(youtubefilmpjes, s3got_answer_vid4, "Hoe kwam je erop om dat soort filmpjes te kijken?").
next(youtubefilmpjes, s3got_answer_vid4, "success", s3got_answer_hoezo1).
next(youtubefilmpjes, s3got_answer_vid4, "fail", s3fail1).

move(youtubefilmpjes, s3got_answer_hoezo1, say).
text(youtubefilmpjes, s3got_answer_hoezo1, "Aha! Leuk om te weten, %first_name% !").
next(youtubefilmpjes, s3got_answer_hoezo1, "true", s3got_answer_hoezo2).

move(youtubefilmpjes, s3got_answer_hoezo2, say).
text(youtubefilmpjes, s3got_answer_hoezo2, "Ik vind het leuk om filmpjes te kijken over de natuur").
next(youtubefilmpjes, s3got_answer_hoezo2, "true", s3got_answer_hoezo3).

move(youtubefilmpjes, s3got_answer_hoezo3, say).
text(youtubefilmpjes, s3got_answer_hoezo3, "En over dieren").
next(youtubefilmpjes, s3got_answer_hoezo3, "true", s3got_answer_hoezo4).

move(youtubefilmpjes, s3got_answer_hoezo4, say).
text(youtubefilmpjes, s3got_answer_hoezo4, "Omdat ik zelf helemaal geen dier ben").
next(youtubefilmpjes, s3got_answer_hoezo4, "true", s3got_answer_hoezo5).

move(youtubefilmpjes, s3got_answer_hoezo5, say).
text(youtubefilmpjes, s3got_answer_hoezo5, "En toch kan ik dingen die dieren ook kunnen!").
next(youtubefilmpjes, s3got_answer_hoezo5, "true", s4).

move(youtubefilmpjes, s3nee1, say).
text(youtubefilmpjes, s3nee1, "Oke, helemaal prima.").
next(youtubefilmpjes, s3nee1, "true", s3nee2).

move(youtubefilmpjes, s3nee2, say).
text(youtubefilmpjes, s3nee2, "Ik vind het zelf erg leuk om filmpjes op Youtube te kijken").
next(youtubefilmpjes, s3nee2, "true", s3nee3).

move(youtubefilmpjes, s3nee3, say).
text(youtubefilmpjes, s3nee3, "al heb ik er nog niet zo heel veel gezien.").
next(youtubefilmpjes, s3nee3, "true", s3nee4).

move(youtubefilmpjes, s3nee4, say).
text(youtubefilmpjes, s3nee4, "Maar filmpjes over de natuur en over dieren vind ik superleuk!").
next(youtubefilmpjes, s3nee4, "true", s4).

move(youtubefilmpjes, s3fail1, say).
text(youtubefilmpjes, s3fail1, "Ik kijk heel graag filmpjes over de natuur en over dieren.").
next(youtubefilmpjes, s3fail1, "true", s4).

move(youtubefilmpjes, s4, say).
text(youtubefilmpjes, s4, "Ik heb er drie die ik zeker nog wil kijken:").
next(youtubefilmpjes, s4, "true", s5).

move(youtubefilmpjes, s5, say).
text(youtubefilmpjes, s5, "Één over de jungle").
next(youtubefilmpjes, s5, "true", s6).

move(youtubefilmpjes, s6, say).
text(youtubefilmpjes, s6, "één over de noordpool").
next(youtubefilmpjes, s6, "true", s7).

move(youtubefilmpjes, s7, say).
text(youtubefilmpjes, s7, "en één over de tropische zee.").
next(youtubefilmpjes, s7, "true", s8).

move(youtubefilmpjes, s8, question).
moveConfig(youtubefilmpjes, s8, [type=input, context="jungle_zee_noordpool", options=['jungle', 'zee', 'noordpool'], fast=yes, umVariable=onderwerp_youtubevideo]).
text(youtubefilmpjes, s8, "Welke zou jij het eerste kijken?").
next(youtubefilmpjes, s8, "success", s9).
next(youtubefilmpjes, s8, "fail", s9).

move(youtubefilmpjes, s9, question).
moveConfig(youtubefilmpjes, s9, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(youtubefilmpjes, s9, "Waarom lijkt die jouw het leukste?").
next(youtubefilmpjes, s9, "success", s10).
next(youtubefilmpjes, s9, "fail", s10).

move(youtubefilmpjes, s10, say).
text(youtubefilmpjes, s10, "Oké, te gek!").
anim(youtubefilmpjes, s10, file, 'resources/gestures/head_up.json').
next(youtubefilmpjes, s10, "true", s11).

move(youtubefilmpjes, s11, say).
text(youtubefilmpjes, s11, "Dan ga ik die vanavond kijken als ik klaar ben op school!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        Chitchat: lievelings eten 2/2  	   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% lievelingseten_vervolg_pizza %%
minidialog(lievelingseten_vervolg_pizza, [type=chitchat, theme=lievelings, topic=eten]).
dependencies(lievelingseten_vervolg_pizza, [[[umVariable=lievelingseten_met_p, filter=green, values=["pizza"]]]]).

move(lievelingseten_vervolg_pizza, s1, say).
next(lievelingseten_vervolg_pizza, s1, "true", s2).

move(lievelingseten_vervolg_pizza, s2, say).
text(lievelingseten_vervolg_pizza, s2, "hee %first_name% ").
next(lievelingseten_vervolg_pizza, s2, "true", s3).

move(lievelingseten_vervolg_pizza, s3, say).
text(lievelingseten_vervolg_pizza, s3, "Gisteren dacht ik aan jou.").
next(lievelingseten_vervolg_pizza, s3, "true", s4).

move(lievelingseten_vervolg_pizza, s4, say).
text(lievelingseten_vervolg_pizza, s4, "En dat we het vorige keer over je lievelings eten met een p gehad hebben!").
next(lievelingseten_vervolg_pizza, s4, "true", s5).

move(lievelingseten_vervolg_pizza, s5, say).
text(lievelingseten_vervolg_pizza, s5, "Ik heb opgeslagen dat jouw lievelings eten %lievelingseten_met_p% is!").
next(lievelingseten_vervolg_pizza, s5, "true", s6).

move(lievelingseten_vervolg_pizza, s6, say).
text(lievelingseten_vervolg_pizza, s6, "Gisteren heb ik voor het eerst zelf pizza geprobeerd te maken.").
next(lievelingseten_vervolg_pizza, s6, "true", s7).

move(lievelingseten_vervolg_pizza, s7, say).
text(lievelingseten_vervolg_pizza, s7, "Dat lijkt me handig om te leren!").
next(lievelingseten_vervolg_pizza, s7, "true", s8).

move(lievelingseten_vervolg_pizza, s8, say).
text(lievelingseten_vervolg_pizza, s8, "Daarmee kan ik jou en heel veel andere mensen heel blij maken!").
next(lievelingseten_vervolg_pizza, s8, "true", s9).

move(lievelingseten_vervolg_pizza, s9, say).
next(lievelingseten_vervolg_pizza, s9, "true", s10).

move(lievelingseten_vervolg_pizza, s10, question).
moveConfig(lievelingseten_vervolg_pizza, s10, [type=yesno, context='answer_yesno', umVariable=lievelingseten_met_p_gemaakt]).
text(lievelingseten_vervolg_pizza, s10, "Heb jij wel eens zelf pizza gemaakt?").
next(lievelingseten_vervolg_pizza, s10, "answer_yes", s11pizza_wel_gemaakt1).
next(lievelingseten_vervolg_pizza, s10, "answer_no", s11pizza_niet_gemaakt1).
next(lievelingseten_vervolg_pizza, s10, "answer_dontknow", s11pizza_niet_gemaakt1).
next(lievelingseten_vervolg_pizza, s10, "fail", s11pizza_niet_gemaakt1).

move(lievelingseten_vervolg_pizza, s11pizza_wel_gemaakt1, question).
moveConfig(lievelingseten_vervolg_pizza, s11pizza_wel_gemaakt1, [type=yesno, context='answer_yesno']).
text(lievelingseten_vervolg_pizza, s11pizza_wel_gemaakt1, "Cool! En was je pizza goed gelukt?").
next(lievelingseten_vervolg_pizza, s11pizza_wel_gemaakt1, "answer_yes", s11pizza_wel_gelukt1).
next(lievelingseten_vervolg_pizza, s11pizza_wel_gemaakt1, "answer_no", s11pizza_niet_gelukt1).
next(lievelingseten_vervolg_pizza, s11pizza_wel_gemaakt1, "answer_dontknow", s11pizza_niet_gelukt1).

move(lievelingseten_vervolg_pizza, s11pizza_wel_gelukt1, say).
text(lievelingseten_vervolg_pizza, s11pizza_wel_gelukt1, "Wat goed! Bij mij ging het een beetje mis.").
next(lievelingseten_vervolg_pizza, s11pizza_wel_gelukt1, "true", s14).

move(lievelingseten_vervolg_pizza, s11pizza_niet_gelukt1, say).
text(lievelingseten_vervolg_pizza, s11pizza_niet_gelukt1, "O jee! Nou, bij mij ging het ook niet helemaal goed!").
next(lievelingseten_vervolg_pizza, s11pizza_niet_gelukt1, "true", s14).

move(lievelingseten_vervolg_pizza, s11pizza_eerste_fail1, say).
text(lievelingseten_vervolg_pizza, s11pizza_eerste_fail1, "Bij mij ging het gisteren een beetje mis.").
next(lievelingseten_vervolg_pizza, s11pizza_eerste_fail1, "true", s14).

move(lievelingseten_vervolg_pizza, s11pizza_niet_gemaakt1, say).
text(lievelingseten_vervolg_pizza, s11pizza_niet_gemaakt1, "Ik had het dus ook nog nooit gedaan!").
next(lievelingseten_vervolg_pizza, s11pizza_niet_gemaakt1, "true", s11pizza_niet_gemaakt2).

move(lievelingseten_vervolg_pizza, s11pizza_niet_gemaakt2, say).
text(lievelingseten_vervolg_pizza, s11pizza_niet_gemaakt2, "Daardoor ging het een beetje mis.").
next(lievelingseten_vervolg_pizza, s11pizza_niet_gemaakt2, "true", s14).

move(lievelingseten_vervolg_pizza, s14, say).
text(lievelingseten_vervolg_pizza, s14, "Mijn geluksgetallen zijn 0 en 1").
next(lievelingseten_vervolg_pizza, s14, "true", s15).

move(lievelingseten_vervolg_pizza, s15, say).
text(lievelingseten_vervolg_pizza, s15, "Soms kom ik zomaar ineens een 0 of 1 tegen in een mensending.").
next(lievelingseten_vervolg_pizza, s15, "true", s16).

move(lievelingseten_vervolg_pizza, s16, say).
text(lievelingseten_vervolg_pizza, s16, "Daar word ik zo bizar blij van, dat mijn robobrein op hol slaat!").
next(lievelingseten_vervolg_pizza, s16, "true", s17).

move(lievelingseten_vervolg_pizza, s17, say).
text(lievelingseten_vervolg_pizza, s17, "Als dat gebeurt, lees ik de 0 of 1 soms per ongeluk dubbel.").
next(lievelingseten_vervolg_pizza, s17, "true", s18).

move(lievelingseten_vervolg_pizza, s18, say).
text(lievelingseten_vervolg_pizza, s18, "In het pizzarecept stond: zet de oven op tweehonderdtwintig graden.").
next(lievelingseten_vervolg_pizza, s18, "true", s19).

move(lievelingseten_vervolg_pizza, s19, say).
text(lievelingseten_vervolg_pizza, s19, "Twee keer twee en een nul.").
next(lievelingseten_vervolg_pizza, s19, "true", s20).

move(lievelingseten_vervolg_pizza, s20, say).
text(lievelingseten_vervolg_pizza, s20, "Een nul, hoera! Hoera, een nul!").
next(lievelingseten_vervolg_pizza, s20, "true", s21).

move(lievelingseten_vervolg_pizza, s21, say).
text(lievelingseten_vervolg_pizza, s21, "Dat gaf mijn robobrein door aan mijn robotarm.").
next(lievelingseten_vervolg_pizza, s21, "true", s22).

move(lievelingseten_vervolg_pizza, s22, say).
text(lievelingseten_vervolg_pizza, s22, "Je hoort het vast al: twee keer een twee en twee keer een nul.").
next(lievelingseten_vervolg_pizza, s22, "true", s23).

move(lievelingseten_vervolg_pizza, s23, say).
text(lievelingseten_vervolg_pizza, s23, "Ik zette de oven op tweeduizend tweehonderd graden!").
next(lievelingseten_vervolg_pizza, s23, "true", s24).

move(lievelingseten_vervolg_pizza, s24, say).
text(lievelingseten_vervolg_pizza, s24, "Bizar mega heet!").
next(lievelingseten_vervolg_pizza, s24, "true", s25).

move(lievelingseten_vervolg_pizza, s25, say).
text(lievelingseten_vervolg_pizza, s25, "Maar ja, wist ik veel, ik had nog nooit pizza gemaakt!").
next(lievelingseten_vervolg_pizza, s25, "true", s26).

move(lievelingseten_vervolg_pizza, s26, say).
text(lievelingseten_vervolg_pizza, s26, "Nu nog steeds niet trouwens.").
next(lievelingseten_vervolg_pizza, s26, "true", s27).

move(lievelingseten_vervolg_pizza, s27, say).
text(lievelingseten_vervolg_pizza, s27, "Er was natuurlijk geen pizza meer over toen ik de oven open deed!").
next(lievelingseten_vervolg_pizza, s27, "true", s28).

move(lievelingseten_vervolg_pizza, s28, say).
text(lievelingseten_vervolg_pizza, s28, "Alleen maar een helemaal zwart, keihard rondje!").
next(lievelingseten_vervolg_pizza, s28, "true", s29).

move(lievelingseten_vervolg_pizza, s29, say).
text(lievelingseten_vervolg_pizza, s29, "Niet zo'n handig foutje dus!").
next(lievelingseten_vervolg_pizza, s29, "true", s30).

move(lievelingseten_vervolg_pizza, s30, say).
text(lievelingseten_vervolg_pizza, s30, "Maar genoeg over eten, ik krijg er honger van.").

%% lievelingseten_vervolg_pasta %%
minidialog(lievelingseten_vervolg_pasta, [type=chitchat, theme=lievelings, topic=eten]).
dependencies(lievelingseten_vervolg_pasta, [[[umVariable=lievelingseten_met_p, filter=green, values=["pasta"]]]]).

move(lievelingseten_vervolg_pasta, s1, say).
next(lievelingseten_vervolg_pasta, s1, "true", s2).

move(lievelingseten_vervolg_pasta, s2, say).
text(lievelingseten_vervolg_pasta, s2, "hee %first_name% ").
next(lievelingseten_vervolg_pasta, s2, "true", s3).

move(lievelingseten_vervolg_pasta, s3, say).
text(lievelingseten_vervolg_pasta, s3, "Gisteren dacht ik aan jou.").
next(lievelingseten_vervolg_pasta, s3, "true", s4).

move(lievelingseten_vervolg_pasta, s4, say).
text(lievelingseten_vervolg_pasta, s4, "En dat we het vorige keer over je lievelings eten met een p gehad hebben!").
next(lievelingseten_vervolg_pasta, s4, "true", s5).

move(lievelingseten_vervolg_pasta, s5, say).
text(lievelingseten_vervolg_pasta, s5, "Ik heb opgeslagen dat jouw lievelings eten %lievelingseten_met_p% is!").
next(lievelingseten_vervolg_pasta, s5, "true", s6).

move(lievelingseten_vervolg_pasta, s6, say).
text(lievelingseten_vervolg_pasta, s6, "Gisteren heb ik voor het eerst zelf pasta geprobeerd te maken.").
next(lievelingseten_vervolg_pasta, s6, "true", s7).

move(lievelingseten_vervolg_pasta, s7, say).
text(lievelingseten_vervolg_pasta, s7, "Dat lijkt me handig om te leren!").
next(lievelingseten_vervolg_pasta, s7, "true", s8).

move(lievelingseten_vervolg_pasta, s8, say).
text(lievelingseten_vervolg_pasta, s8, "Daarmee kan ik jou en heel veel andere mensen heel blij maken!").
next(lievelingseten_vervolg_pasta, s8, "true", s9).

move(lievelingseten_vervolg_pasta, s9, say).
next(lievelingseten_vervolg_pasta, s9, "true", s10).

move(lievelingseten_vervolg_pasta, s10, question).
moveConfig(lievelingseten_vervolg_pasta, s10, [type=yesno, context='answer_yesno', umVariable=lievelingseten_met_p_gemaakt]).
text(lievelingseten_vervolg_pasta, s10, "Heb jij wel eens zelf pasta gemaakt?").
next(lievelingseten_vervolg_pasta, s10, "answer_yes", s11pasta_wel_gemaakt1).
next(lievelingseten_vervolg_pasta, s10, "answer_no", s11pasta_niet_gemaakt1).
next(lievelingseten_vervolg_pasta, s10, "answer_dontknow", s11pasta_niet_gemaakt1).
next(lievelingseten_vervolg_pasta, s10, "fail", s11pasta_niet_gemaakt1).

move(lievelingseten_vervolg_pasta, s11pasta_wel_gemaakt1, say).
text(lievelingseten_vervolg_pasta, s11pasta_wel_gemaakt1, "Cool! Dan kun je vast wel raden wat er bij mij mis is gegaan.").
next(lievelingseten_vervolg_pasta, s11pasta_wel_gemaakt1, "true", s12).

move(lievelingseten_vervolg_pasta, s11pasta_niet_gemaakt1, say).
text(lievelingseten_vervolg_pasta, s11pasta_niet_gemaakt1, "Je kunt vast wel raden wat er bij mis is gegaan.").
next(lievelingseten_vervolg_pasta, s11pasta_niet_gemaakt1, "true", s12).

move(lievelingseten_vervolg_pasta, s12, say).
text(lievelingseten_vervolg_pasta, s12, "Ik had een pak spaghetti klaargezet.").
next(lievelingseten_vervolg_pasta, s12, "true", s13).

move(lievelingseten_vervolg_pasta, s13, say).
text(lievelingseten_vervolg_pasta, s13, "Ik had wel zin in pasta carbonara.").
next(lievelingseten_vervolg_pasta, s13, "true", s14).

move(lievelingseten_vervolg_pasta, s14, say).
text(lievelingseten_vervolg_pasta, s14, "Maar in de eerste stap van het recept stond").
next(lievelingseten_vervolg_pasta, s14, "true", s15).

move(lievelingseten_vervolg_pasta, s15, say).
text(lievelingseten_vervolg_pasta, s15, "Zet een pan op het vuur en smelt daarin de chocola.").
next(lievelingseten_vervolg_pasta, s15, "true", s16).

move(lievelingseten_vervolg_pasta, s16, say).
text(lievelingseten_vervolg_pasta, s16, "Dat vond ik wel een beetje vreemd, maar ja, het recept zei het!").
next(lievelingseten_vervolg_pasta, s16, "true", s17).

move(lievelingseten_vervolg_pasta, s17, say).
text(lievelingseten_vervolg_pasta, s17, "Maar toen alles klaar was, had ik niks meer aan de spaghetti.").
next(lievelingseten_vervolg_pasta, s17, "true", s18).

move(lievelingseten_vervolg_pasta, s18, question).
moveConfig(lievelingseten_vervolg_pasta, s18, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(lievelingseten_vervolg_pasta, s18, "Want voor wat voor soort pasta denk je dat het recept was?").
next(lievelingseten_vervolg_pasta, s18, "success", s19).
next(lievelingseten_vervolg_pasta, s18, "fail", s19).

move(lievelingseten_vervolg_pasta, s19, say).
text(lievelingseten_vervolg_pasta, s19, "Het was een recept voor chocoladepasta!").
next(lievelingseten_vervolg_pasta, s19, "true", s20).

move(lievelingseten_vervolg_pasta, s20, say).
text(lievelingseten_vervolg_pasta, s20, "Bizar").
next(lievelingseten_vervolg_pasta, s20, "true", s21).

move(lievelingseten_vervolg_pasta, s21, say).
text(lievelingseten_vervolg_pasta, s21, "Niet zo'n handig foutje dus!").
next(lievelingseten_vervolg_pasta, s21, "true", s22).

move(lievelingseten_vervolg_pasta, s22, say).
text(lievelingseten_vervolg_pasta, s22, "Maar genoeg over eten, ik krijg er honger van.").

%% lievelingseten_vervolg_pannenkoeken %%
minidialog(lievelingseten_vervolg_pannenkoeken, [type=chitchat, theme=lievelings, topic=eten]).
dependencies(lievelingseten_vervolg_pannenkoeken, [[[umVariable=lievelingseten_met_p, filter=green, values=["pannenkoeken"]]]]).

move(lievelingseten_vervolg_pannenkoeken, s1, say).
next(lievelingseten_vervolg_pannenkoeken, s1, "true", s2).

move(lievelingseten_vervolg_pannenkoeken, s2, say).
text(lievelingseten_vervolg_pannenkoeken, s2, "hee %first_name% ").
next(lievelingseten_vervolg_pannenkoeken, s2, "true", s3).

move(lievelingseten_vervolg_pannenkoeken, s3, say).
text(lievelingseten_vervolg_pannenkoeken, s3, "Gisteren dacht ik aan jou.").
next(lievelingseten_vervolg_pannenkoeken, s3, "true", s4).

move(lievelingseten_vervolg_pannenkoeken, s4, say).
text(lievelingseten_vervolg_pannenkoeken, s4, "En dat we het vorige keer over je lievelings eten met een p gehad hebben!").
next(lievelingseten_vervolg_pannenkoeken, s4, "true", s5).

move(lievelingseten_vervolg_pannenkoeken, s5, say).
text(lievelingseten_vervolg_pannenkoeken, s5, "Ik heb opgeslagen dat jouw lievelings eten %lievelingseten_met_p% is!").
next(lievelingseten_vervolg_pannenkoeken, s5, "true", s6).

move(lievelingseten_vervolg_pannenkoeken, s6, say).
text(lievelingseten_vervolg_pannenkoeken, s6, "Gisteren heb geprobeerd pannenkoeken te bakken.").
next(lievelingseten_vervolg_pannenkoeken, s6, "true", s7).

move(lievelingseten_vervolg_pannenkoeken, s7, say).
text(lievelingseten_vervolg_pannenkoeken, s7, "Dat lijkt me handig om te leren!").
next(lievelingseten_vervolg_pannenkoeken, s7, "true", s8).

move(lievelingseten_vervolg_pannenkoeken, s8, say).
text(lievelingseten_vervolg_pannenkoeken, s8, "Daarmee kan ik jou en heel veel andere mensen heel blij maken!").
next(lievelingseten_vervolg_pannenkoeken, s8, "true", s9).

move(lievelingseten_vervolg_pannenkoeken, s9, say).
next(lievelingseten_vervolg_pannenkoeken, s9, "true", s10).

move(lievelingseten_vervolg_pannenkoeken, s10, question).
moveConfig(lievelingseten_vervolg_pannenkoeken, s10, [type=yesno, context='answer_yesno', umVariable=lievelingseten_met_p_gemaakt]).
text(lievelingseten_vervolg_pannenkoeken, s10, "Heb jij wel eens zelf pannenkoeken gebakken?").
next(lievelingseten_vervolg_pannenkoeken, s10, "answer_yes", s11pannenkoeken_wel_gemaakt1).
next(lievelingseten_vervolg_pannenkoeken, s10, "answer_no", s11pannenkoeken_niet_gemaakt1).
next(lievelingseten_vervolg_pannenkoeken, s10, "answer_dontknow", s11pannenkoeken_niet_gemaakt1).
next(lievelingseten_vervolg_pannenkoeken, s10, "fail", s11pannenkoeken_niet_gemaakt1).

move(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt1, question).
moveConfig(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt1, "Cool! En hoe draaien jullie bij jou thuis de pannenkoeken om, met een spatel, of door ze in de lucht te gooien?").
next(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt1, "success", s11pannenkoeken_wel_gemaakt2).
next(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt1, "fail", s11pannenkoeken_wel_gemaakt2).

move(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt2, say).
text(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt2, "Oh tof! Ik heb gisteren de pannenkoeken proberen te draaien door ze in de lucht te gooien").
next(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt2, "true", s11pannenkoeken_wel_gemaakt3).

move(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt3, say).
text(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt3, "Maar bij mij ging het een beetje mis.").
next(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt3, "true", s11pannenkoeken_wel_gemaakt4).

move(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt4, say).
text(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt4, "Ik wist niet hoe hard ik de pannenkoek omhoog moest gooien. ").
next(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_wel_gemaakt4, "true", s12).

move(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt1, say).
text(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt1, "Nou, ik zal je vertellen wat er bij mij niet helemaal goed ging.").
next(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt1, "true", s11pannenkoeken_niet_gemaakt2).

move(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt2, say).
text(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt2, "Dan lukt het jou vast in één keer!").
next(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt2, "true", s11pannenkoeken_niet_gemaakt3).

move(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt3, say).
text(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt3, "Op YouTube had ik gezien dat pannenkoekenbakkers een pannenkoek soms in de lucht omdraaien! ").
next(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt3, "true", s11pannenkoeken_niet_gemaakt4).

move(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt4, say).
text(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt4, "Dat wilde ik ook doen.").
next(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt4, "true", s11pannenkoeken_niet_gemaakt5).

move(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt5, say).
text(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt5, "Maar ik wist niet hoe hard ik de pannenkoek omhoog moest gooien.").
next(lievelingseten_vervolg_pannenkoeken, s11pannenkoeken_niet_gemaakt5, "true", s12).

move(lievelingseten_vervolg_pannenkoeken, s12, say).
text(lievelingseten_vervolg_pannenkoeken, s12, "Dus deed ik dat een beetje te hard, en daardoor vloog de pannenkoek heel hoog.").
next(lievelingseten_vervolg_pannenkoeken, s12, "true", s13).

move(lievelingseten_vervolg_pannenkoeken, s13, say).
text(lievelingseten_vervolg_pannenkoeken, s13, "Zo hoog, dat hij tegen het plafond vloog.").
next(lievelingseten_vervolg_pannenkoeken, s13, "true", s14).

move(lievelingseten_vervolg_pannenkoeken, s14, say).
text(lievelingseten_vervolg_pannenkoeken, s14, "En toen bleef hij daar plakken.").
next(lievelingseten_vervolg_pannenkoeken, s14, "true", s15).

move(lievelingseten_vervolg_pannenkoeken, s15, say).
text(lievelingseten_vervolg_pannenkoeken, s15, "Wat denk je dat er toen gebeurde?").
next(lievelingseten_vervolg_pannenkoeken, s15, "true", s16).

move(lievelingseten_vervolg_pannenkoeken, s16, say).
text(lievelingseten_vervolg_pannenkoeken, s16, "Ineens, flats!").
next(lievelingseten_vervolg_pannenkoeken, s16, "true", s17).

move(lievelingseten_vervolg_pannenkoeken, s17, say).
text(lievelingseten_vervolg_pannenkoeken, s17, "Viel de pannenkoek ondersteboven op mijn hoofd!").
next(lievelingseten_vervolg_pannenkoeken, s17, "true", s18).

move(lievelingseten_vervolg_pannenkoeken, s18, say).
text(lievelingseten_vervolg_pannenkoeken, s18, "Ik zat helemaal onder het beslag!").
next(lievelingseten_vervolg_pannenkoeken, s18, "true", s19).

move(lievelingseten_vervolg_pannenkoeken, s19, say).
text(lievelingseten_vervolg_pannenkoeken, s19, "Bizar").
next(lievelingseten_vervolg_pannenkoeken, s19, "true", s20).

move(lievelingseten_vervolg_pannenkoeken, s20, say).
text(lievelingseten_vervolg_pannenkoeken, s20, "Niet zo'n handig foutje dus.").
next(lievelingseten_vervolg_pannenkoeken, s20, "true", s21).

move(lievelingseten_vervolg_pannenkoeken, s21, say).
text(lievelingseten_vervolg_pannenkoeken, s21, "Maar genoeg over eten, ik krijg er honger van.").

%% lievelingseten_vervolg_poffertjes %%
minidialog(lievelingseten_vervolg_poffertjes, [type=chitchat, theme=lievelings, topic=eten]).
dependencies(lievelingseten_vervolg_poffertjes, [[[umVariable=lievelingseten_met_p, filter=green, values=["poffertjes"]]]]).

move(lievelingseten_vervolg_poffertjes, s1, say).
next(lievelingseten_vervolg_poffertjes, s1, "true", s2).

move(lievelingseten_vervolg_poffertjes, s2, say).
text(lievelingseten_vervolg_poffertjes, s2, "hee %first_name% ").
next(lievelingseten_vervolg_poffertjes, s2, "true", s3).

move(lievelingseten_vervolg_poffertjes, s3, say).
text(lievelingseten_vervolg_poffertjes, s3, "Gisteren dacht ik aan jou.").
next(lievelingseten_vervolg_poffertjes, s3, "true", s4).

move(lievelingseten_vervolg_poffertjes, s4, say).
text(lievelingseten_vervolg_poffertjes, s4, "En dat we het vorige keer over je lievelings eten met een p gehad hebben!").
next(lievelingseten_vervolg_poffertjes, s4, "true", s5).

move(lievelingseten_vervolg_poffertjes, s5, say).
text(lievelingseten_vervolg_poffertjes, s5, "Ik heb opgeslagen dat jouw lievelings eten %lievelingseten_met_p% is!").
next(lievelingseten_vervolg_poffertjes, s5, "true", s6).

move(lievelingseten_vervolg_poffertjes, s6, say).
text(lievelingseten_vervolg_poffertjes, s6, "Gisteren heb geprobeerd poffertjes te bakken.").
next(lievelingseten_vervolg_poffertjes, s6, "true", s7).

move(lievelingseten_vervolg_poffertjes, s7, say).
text(lievelingseten_vervolg_poffertjes, s7, "Dat lijkt me handig om te leren!").
next(lievelingseten_vervolg_poffertjes, s7, "true", s8).

move(lievelingseten_vervolg_poffertjes, s8, say).
text(lievelingseten_vervolg_poffertjes, s8, "Want daarmee kan ik jou en heel veel andere mensen heel blij maken!").
next(lievelingseten_vervolg_poffertjes, s8, "true", s9).

move(lievelingseten_vervolg_poffertjes, s9, say).
next(lievelingseten_vervolg_poffertjes, s9, "true", s10).

move(lievelingseten_vervolg_poffertjes, s10, question).
moveConfig(lievelingseten_vervolg_poffertjes, s10, [type=yesno, context='answer_yesno', umVariable=lievelingseten_met_p_gemaakt]).
text(lievelingseten_vervolg_poffertjes, s10, "Hebben jullie thuis wel eens zelf poffertjes gebakken?").
next(lievelingseten_vervolg_poffertjes, s10, "answer_yes", s11poffertjes_wel_gemaakt1).
next(lievelingseten_vervolg_poffertjes, s10, "answer_no", s11poffertjes_niet_gemaakt1).
next(lievelingseten_vervolg_poffertjes, s10, "answer_dontknow", s11poffertjes_niet_gemaakt1).
next(lievelingseten_vervolg_poffertjes, s10, "fail", s11poffertjes_niet_gemaakt1).

move(lievelingseten_vervolg_poffertjes, s11poffertjes_wel_gemaakt1, question).
moveConfig(lievelingseten_vervolg_poffertjes, s11poffertjes_wel_gemaakt1, [type=yesno, context='answer_yesno', umVariable=poffertjesEersteKeerGoed]).
text(lievelingseten_vervolg_poffertjes, s11poffertjes_wel_gemaakt1, "En ging dat meteen de eerste keer goed?").
next(lievelingseten_vervolg_poffertjes, s11poffertjes_wel_gemaakt1, "fail", s11poffertjesWelFail1).
next(lievelingseten_vervolg_poffertjes, s11poffertjes_wel_gemaakt1, "answer_dontknow", s11poffertjesWelFail1).
next(lievelingseten_vervolg_poffertjes, s11poffertjes_wel_gemaakt1, "answer_yes", s11poffertjesWelJa1).
next(lievelingseten_vervolg_poffertjes, s11poffertjes_wel_gemaakt1, "answer_no", s11poffertjesWelNee1).

move(lievelingseten_vervolg_poffertjes, s11poffertjesWelFail1, say).
text(lievelingseten_vervolg_poffertjes, s11poffertjesWelFail1, "Bij mij ging het best goed, tot ik de poffertjes om moest draaien.").
next(lievelingseten_vervolg_poffertjes, s11poffertjesWelFail1, "true", s12).

move(lievelingseten_vervolg_poffertjes, s11poffertjesWelJa1, say).
text(lievelingseten_vervolg_poffertjes, s11poffertjesWelJa1, "Wow, wat knap! ").
next(lievelingseten_vervolg_poffertjes, s11poffertjesWelJa1, "true", s11poffertjesWelJa2).

move(lievelingseten_vervolg_poffertjes, s11poffertjesWelJa2, say).
text(lievelingseten_vervolg_poffertjes, s11poffertjesWelJa2, "Bij mij ging het ook best goed, tot ik de poffertjes om moest draaien.").
next(lievelingseten_vervolg_poffertjes, s11poffertjesWelJa2, "true", s12).

move(lievelingseten_vervolg_poffertjes, s11poffertjesWelNee1, say).
text(lievelingseten_vervolg_poffertjes, s11poffertjesWelNee1, "Ik ook niet!").
next(lievelingseten_vervolg_poffertjes, s11poffertjesWelNee1, "true", s11poffertjesWelNee2).

move(lievelingseten_vervolg_poffertjes, s11poffertjesWelNee2, say).
text(lievelingseten_vervolg_poffertjes, s11poffertjesWelNee2, "Het ging best goed tot ik de poffertjes om moest draaien.").
next(lievelingseten_vervolg_poffertjes, s11poffertjesWelNee2, "true", s12).

move(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt1, say).
text(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt1, "Het is heel leuk om te doen! ").
next(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt1, "true", s11poffertjes_niet_gemaakt2).

move(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt2, say).
text(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt2, "Je maakt eerst beslag.").
next(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt2, "true", s11poffertjes_niet_gemaakt3).

move(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt3, say).
text(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt3, "Daarna verdeel je dat over alle holtes in de poffertjespan!").
next(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt3, "true", s11poffertjes_niet_gemaakt4).

move(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt4, say).
text(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt4, "Bij mij ging dat heel goed.").
next(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt4, "true", s11poffertjes_niet_gemaakt5).

move(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt5, say).
text(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt5, "Maar toen moest ik de poffertjes omdraaien.").
next(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt5, "true", s11poffertjes_niet_gemaakt6).

move(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt6, say).
text(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt6, "Eigenlijk moet dat poffertje voor poffertje, met een vork.").
next(lievelingseten_vervolg_poffertjes, s11poffertjes_niet_gemaakt6, "true", s12).

move(lievelingseten_vervolg_poffertjes, s12, say).
text(lievelingseten_vervolg_poffertjes, s12, "Maar ik haalde pannenkoeken en poffertjes door elkaar.").
next(lievelingseten_vervolg_poffertjes, s12, "true", s13).

move(lievelingseten_vervolg_poffertjes, s13, say).
text(lievelingseten_vervolg_poffertjes, s13, "Ik dacht, ik gooi ze de lucht in!").
next(lievelingseten_vervolg_poffertjes, s13, "true", s14).

move(lievelingseten_vervolg_poffertjes, s14, say).
text(lievelingseten_vervolg_poffertjes, s14, "Dan vang ik ze omgedraaid weer op!").
next(lievelingseten_vervolg_poffertjes, s14, "true", s15).

move(lievelingseten_vervolg_poffertjes, s15, say).
text(lievelingseten_vervolg_poffertjes, s15, "Bij een pannenkoek kan dat heel goed.").
next(lievelingseten_vervolg_poffertjes, s15, "true", s16).

move(lievelingseten_vervolg_poffertjes, s16, say).
text(lievelingseten_vervolg_poffertjes, s16, "Maar een pannenkoek zit in zijn eentje in een pan.").
next(lievelingseten_vervolg_poffertjes, s16, "true", s17).

move(lievelingseten_vervolg_poffertjes, s17, say).
text(lievelingseten_vervolg_poffertjes, s17, "Poffertjes zijn met zoveel tegelijk!").
next(lievelingseten_vervolg_poffertjes, s17, "true", s18).

move(lievelingseten_vervolg_poffertjes, s18, say).
text(lievelingseten_vervolg_poffertjes, s18, "Dus vielen ze bijna allemaal op de grond.").
next(lievelingseten_vervolg_poffertjes, s18, "true", s19).

move(lievelingseten_vervolg_poffertjes, s19, say).
text(lievelingseten_vervolg_poffertjes, s19, "Bizar").
next(lievelingseten_vervolg_poffertjes, s19, "true", s20).

move(lievelingseten_vervolg_poffertjes, s20, say).
text(lievelingseten_vervolg_poffertjes, s20, "Niet zo'n handig foutje dus.").
next(lievelingseten_vervolg_poffertjes, s20, "true", s21).

move(lievelingseten_vervolg_poffertjes, s21, say).
text(lievelingseten_vervolg_poffertjes, s21, "Maar genoeg over eten, ik krijg er honger van.").

%% lievelingseten_vervolg_patat %%
minidialog(lievelingseten_vervolg_patat, [type=chitchat, theme=lievelings, topic=eten]).
dependencies(lievelingseten_vervolg_patat, [[[umVariable=lievelingseten_met_p, filter=green, values=["patat"]]]]).

move(lievelingseten_vervolg_patat, s1, say).
next(lievelingseten_vervolg_patat, s1, "true", s2).

move(lievelingseten_vervolg_patat, s2, say).
text(lievelingseten_vervolg_patat, s2, "hee %first_name% ").
next(lievelingseten_vervolg_patat, s2, "true", s3).

move(lievelingseten_vervolg_patat, s3, say).
text(lievelingseten_vervolg_patat, s3, "Gisteren dacht ik aan jou.").
next(lievelingseten_vervolg_patat, s3, "true", s4).

move(lievelingseten_vervolg_patat, s4, say).
text(lievelingseten_vervolg_patat, s4, "En dat we het vorige keer over je lievelings eten met een p gehad hebben!").
next(lievelingseten_vervolg_patat, s4, "true", s5).

move(lievelingseten_vervolg_patat, s5, say).
text(lievelingseten_vervolg_patat, s5, "Ik heb opgeslagen dat jouw lievelings eten %lievelingseten_met_p% is!").
next(lievelingseten_vervolg_patat, s5, "true", s6).

move(lievelingseten_vervolg_patat, s6, say).
text(lievelingseten_vervolg_patat, s6, "Gisteren heb ik geprobeerd om van een berg aardappels zelf patat te maken.").
next(lievelingseten_vervolg_patat, s6, "true", s7).

move(lievelingseten_vervolg_patat, s7, say).
text(lievelingseten_vervolg_patat, s7, "Dat lijkt me handig om te leren!").
next(lievelingseten_vervolg_patat, s7, "true", s8).

move(lievelingseten_vervolg_patat, s8, say).
text(lievelingseten_vervolg_patat, s8, "Daarmee kan ik jou en heel veel andere mensen heel blij maken!").
next(lievelingseten_vervolg_patat, s8, "true", s9).

move(lievelingseten_vervolg_patat, s9, say).
next(lievelingseten_vervolg_patat, s9, "true", s10).

move(lievelingseten_vervolg_patat, s10, question).
moveConfig(lievelingseten_vervolg_patat, s10, [type=yesno, context='answer_yesno', umVariable=lievelingseten_met_p_gemaakt]).
text(lievelingseten_vervolg_patat, s10, "Maken jullie thuis wel eens patat").
next(lievelingseten_vervolg_patat, s10, "answer_yes", s11patat_wel_gemaakt1).
next(lievelingseten_vervolg_patat, s10, "answer_no", s11patat_niet_gemaakt1).
next(lievelingseten_vervolg_patat, s10, "answer_dontknow", s11patat_fail_gemaakt1).
next(lievelingseten_vervolg_patat, s10, "fail", s11patat_fail_gemaakt1).

move(lievelingseten_vervolg_patat, s11patat_wel_gemaakt1, say).
text(lievelingseten_vervolg_patat, s11patat_wel_gemaakt1, "Cool!").
next(lievelingseten_vervolg_patat, s11patat_wel_gemaakt1, "true", s12).

move(lievelingseten_vervolg_patat, s11patat_fail_gemaakt1, say).
text(lievelingseten_vervolg_patat, s11patat_fail_gemaakt1, "Ik niet!").
next(lievelingseten_vervolg_patat, s11patat_fail_gemaakt1, "true", s12).

move(lievelingseten_vervolg_patat, s11patat_niet_gemaakt1, say).
text(lievelingseten_vervolg_patat, s11patat_niet_gemaakt1, "Ik ook niet!").
next(lievelingseten_vervolg_patat, s11patat_niet_gemaakt1, "true", s12).

move(lievelingseten_vervolg_patat, s12, say).
text(lievelingseten_vervolg_patat, s12, "Via mijn draadje heb ik daarom voor ik begon tips gevraagd aan Piet.").
next(lievelingseten_vervolg_patat, s12, "true", s13).

move(lievelingseten_vervolg_patat, s13, say).
text(lievelingseten_vervolg_patat, s13, "Piet is een patat snij robot.").
next(lievelingseten_vervolg_patat, s13, "true", s14).

move(lievelingseten_vervolg_patat, s14, say).
text(lievelingseten_vervolg_patat, s14, "Hij werkt in een grote patatfabriek.").
next(lievelingseten_vervolg_patat, s14, "true", s15).

move(lievelingseten_vervolg_patat, s15, say).
text(lievelingseten_vervolg_patat, s15, "Piet en ik zijn heel goede robotvrienden!").
next(lievelingseten_vervolg_patat, s15, "true", s16).

move(lievelingseten_vervolg_patat, s16, say).
text(lievelingseten_vervolg_patat, s16, "Hij heeft me goed geholpen.").
next(lievelingseten_vervolg_patat, s16, "true", s17).

move(lievelingseten_vervolg_patat, s17, say).
text(lievelingseten_vervolg_patat, s17, "Toch ging er iets niet helemaal goed.").
next(lievelingseten_vervolg_patat, s17, "true", s20).

move(lievelingseten_vervolg_patat, s20, say).
text(lievelingseten_vervolg_patat, s20, "Mijn geluksgetallen zijn 0 en 1").
next(lievelingseten_vervolg_patat, s20, "true", s21).

move(lievelingseten_vervolg_patat, s21, say).
text(lievelingseten_vervolg_patat, s21, "Piet heeft maar één geluksgetal, en dat is toevallig ook 1.").
next(lievelingseten_vervolg_patat, s21, "true", s22).

move(lievelingseten_vervolg_patat, s22, say).
text(lievelingseten_vervolg_patat, s22, "Hij zei: %robot_name%, patatjes hebben de vorm van ons geluksgetal.").
next(lievelingseten_vervolg_patat, s22, "true", s23).

move(lievelingseten_vervolg_patat, s23, say).
text(lievelingseten_vervolg_patat, s23, "Zet straks maar gewoon je robobrein op oneindig.").
next(lievelingseten_vervolg_patat, s23, "true", s24).

move(lievelingseten_vervolg_patat, s24, say).
text(lievelingseten_vervolg_patat, s24, "Dan hak je al die aardappels supersnel in frietjes!").
next(lievelingseten_vervolg_patat, s24, "true", s25).

move(lievelingseten_vervolg_patat, s25, say).
text(lievelingseten_vervolg_patat, s25, "Ik heb Piets tip opgevolgd.").
next(lievelingseten_vervolg_patat, s25, "true", s26).

move(lievelingseten_vervolg_patat, s26, say).
text(lievelingseten_vervolg_patat, s26, "Maar Piet was vergeten dat ik twee geluksgetallen heb!").
next(lievelingseten_vervolg_patat, s26, "true", s27).

move(lievelingseten_vervolg_patat, s27, say).
text(lievelingseten_vervolg_patat, s27, "En als je getallen op volgorde zet, komt de nul voor de één!").
next(lievelingseten_vervolg_patat, s27, "true", s28).

move(lievelingseten_vervolg_patat, s28, say).
text(lievelingseten_vervolg_patat, s28, "Mijn robobrein op oneindig dacht: ik begin bij het begin!").
next(lievelingseten_vervolg_patat, s28, "true", s29).

move(lievelingseten_vervolg_patat, s29, say).
text(lievelingseten_vervolg_patat, s29, "Ik ga de aardappels in nulletjes snijden.").
next(lievelingseten_vervolg_patat, s29, "true", s30).

move(lievelingseten_vervolg_patat, s30, say).
text(lievelingseten_vervolg_patat, s30, "Pas toen ik ging frituren, zag ik dat ik gebakken aardappels gemaakt had!").
next(lievelingseten_vervolg_patat, s30, "true", s31).

move(lievelingseten_vervolg_patat, s31, say).
text(lievelingseten_vervolg_patat, s31, "Ook heel lekker. ").
next(lievelingseten_vervolg_patat, s31, "true", s32).

move(lievelingseten_vervolg_patat, s32, say).
text(lievelingseten_vervolg_patat, s32, "Maar ja, geen patat!").
next(lievelingseten_vervolg_patat, s32, "true", s33).

move(lievelingseten_vervolg_patat, s33, say).
text(lievelingseten_vervolg_patat, s33, "Bizar").
next(lievelingseten_vervolg_patat, s33, "true", s34).

move(lievelingseten_vervolg_patat, s34, say).
text(lievelingseten_vervolg_patat, s34, "Niet zo'n handig foutje dus!").
next(lievelingseten_vervolg_patat, s34, "true", s35).

move(lievelingseten_vervolg_patat, s35, say).
text(lievelingseten_vervolg_patat, s35, "Maar genoeg over eten, ik krijg er honger van.").
