%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  		Session 1: Book Selection Minidialogs	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Backstory			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(backstory_bookworm, [type=functional, function=backstory]).
move(backstory_bookworm, s1, say).
text(backstory_bookworm, s1, "Ik ben hier nu op school omdat ik een leesrobot ben geworden.").
next(backstory_bookworm, s1, "true", s2).

move(backstory_bookworm, s2, say).
text(backstory_bookworm, s2, "Ik help kinderen om lezen wat leuker te vinden").
next(backstory_bookworm, s2, "true", s3).

move(backstory_bookworm, s3, say).
text(backstory_bookworm, s3, "Dat is niet altijd zo geweest").
next(backstory_bookworm, s3, "true", s4).

move(backstory_bookworm, s4, say).
text(backstory_bookworm, s4, "Vroeger vond ik lezen zelf namelijk helemaal niet zo leuk zoals je misschien al weet.").
next(backstory_bookworm, s4, "true", s5).

move(backstory_bookworm, s5, say).
text(backstory_bookworm, s5, "Totdat ik zelf een lievelingsboek kreeg: Peter Pan van James Barri. Misschien kan je je dat nog herinneren.").
next(backstory_bookworm, s5, "true", s6).

move(backstory_bookworm, s6, say).
text(backstory_bookworm, s6, "Dat boek heeft me echt geleerd hoe leuk het is om je fantasie te gebruiken").
next(backstory_bookworm, s6, "true", s7).

move(backstory_bookworm, s7, question).
moveConfig(backstory_bookworm, s7, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=favorite_book]).
text(backstory_bookworm, s7, "Hee %first_name% Wat is eigenlijk jouw lievelingsboek?").
next(backstory_bookworm, s7, "success", s8).
next(backstory_bookworm, s7, "fail", s8f).

move(backstory_bookworm, s8, say).
text(backstory_bookworm, s8, "wojoo, leuk. Goed om te weten.").
next(backstory_bookworm, s8, "true", s9).

move(backstory_bookworm, s8f, say).
text(backstory_bookworm, s8f, "Oke. Cool.").
next(backstory_bookworm, s8f, "true", s9).

move(backstory_bookworm, s9, question).
moveConfig(backstory_bookworm, s9, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(backstory_bookworm, s9, "Wat vind je daar zo leuk aan?").
next(backstory_bookworm, s9, "success", s10).
next(backstory_bookworm, s9, "fail", s11).

move(backstory_bookworm, s10, say).
text(backstory_bookworm, s10, "Oh dat klinkt ook leuk zeg! Ik kan me niet goed herinneren of ik die ooit gelezen heb eigenlijk!").
next(backstory_bookworm, s10, "true", s11).

move(backstory_bookworm, s11, say).
text(backstory_bookworm, s11, "Ik heb wel best wat boeken gelezen. Maar het onthouden van alles lukt niet altijd. Dat vind ik ook niet zo erg.").
next(backstory_bookworm, s11, "true", s12).

move(backstory_bookworm, s12, say).
text(backstory_bookworm, s12, "Weet je nog dat ik vertelde over Siri? Die mij hielp bij het lezen van mijn eerste favoriete boek?").
next(backstory_bookworm, s12, "true", s13).

move(backstory_bookworm, s13, say).
text(backstory_bookworm, s13, "Sindsdien vond ik het boeken lezen zo leuk, dat ik zelfs boeken ben gaan sparen.").
next(backstory_bookworm, s13, "true", s14).

move(backstory_bookworm, s14, say).
text(backstory_bookworm, s14, "Weet je wat ik zo leuk vind aan echte boeken van papier? Ze zijn vaak zo mooi gemaakt! met een plaat op de voorkant en ze ruiken soms zo lekker.").
next(backstory_bookworm, s14, "true", s15).

move(backstory_bookworm, s15, say).
text(backstory_bookworm, s15, "Door dat sparen raakte mijn boekenkast zo vol dat de kast uitpuilde van de boeken en ze niet meer in mijn boekenkast passen").
next(backstory_bookworm, s15, "true", s16).

move(backstory_bookworm, s16, say).
text(backstory_bookworm, s16, "Het zijn iets van 160!").
next(backstory_bookworm, s16, "true", s17).

move(backstory_bookworm, s17, say).
text(backstory_bookworm, s17, "Hoeveel boeken heb jij ongeveer in je kamer denk je? ").
next(backstory_bookworm, s17, "true", s18).

move(backstory_bookworm, s18, question).
moveConfig(backstory_bookworm, s18, [type=yesno, context="bookamount", options=['geen', 'minder', 'meer'], fast=yes, umVariable=amount_books]).
text(backstory_bookworm, s18, "Geen, minder dan 5, of meer dan 5?").
next(backstory_bookworm, s18, "geen", s19geen).
next(backstory_bookworm, s18, "minder", s19minder).
next(backstory_bookworm, s18, "meer", s19meer).
next(backstory_bookworm, s18, "fail", s20).

move(backstory_bookworm, s19geen, say).
text(backstory_bookworm, s19geen, "Dan komt het goed uit dat ik volgende week een boek voor je te leen heb.").
next(backstory_bookworm, s19geen, "true", s20).

move(backstory_bookworm,s19minder, say).
text(backstory_bookworm,s19minder, "Dat is al een goed begin van een verzameling dat alleen maar kan groeien.").
next(backstory_bookworm,s19minder, "true", s20).

move(backstory_bookworm,s19meer, say).
text(backstory_bookworm,s19meer, "Dat is al een goeie verzameling zeg").
next(backstory_bookworm,s19meer, "true", s20).

move(backstory_bookworm, s20, say).
text(backstory_bookworm, s20, "Doordat ik nu zo veel boeken heb, leen ik ze uit aan nieuwe vrienden.").
next(backstory_bookworm, s20, "true", s21).

move(backstory_bookworm, s21, say).
text(backstory_bookworm, s21, "Die hebben dan weer wat nieuws om te lezen!").
next(backstory_bookworm, s21, "true", s22).

move(backstory_bookworm, s22, say).
text(backstory_bookworm, s22, "Dan ga ik schatzoeken in mijn boekenkast. Ik kan voor iedereen wel wat vinden").
next(backstory_bookworm, s22, "true", s23).

move(backstory_bookworm, s23, say).
text(backstory_bookworm, s23, "Soms vind ik een boek waarvan ik denk dat het helemaal bij iemand past.").
next(backstory_bookworm, s23, "true", s24).

move(backstory_bookworm, s24, say).
text(backstory_bookworm, s24, "Maar soms kies ik er ook 1 omdat ik denk dat het leuk is voor diegene om eens wat anders te lezen").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	             Book Preferences			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(book_preferences, [type=functional, function=book_preferences]).
move(book_preferences, s1, say).
text(book_preferences, s1, "Door de boeken die ik lees leer ik steeds beter lezen. Dat kan ik namelijk niet zo goed als echte kinderen zoals jij.").
next(book_preferences, s1, "true", s2).

move(book_preferences, s2, say).
text(book_preferences, s2, "Wel kan ik goed fantaseren. Dus als ik iets geks zeg komt dat misschien daardoor.").
next(book_preferences, s2, "true", s3).

move(book_preferences, s3, say).
text(book_preferences, s3, "Vandaag gaan we nog niet lezen, maar verhalen bedenken. Dan kan ik leren over waar jij van houd, en jij kan leren wat ik leuk vind.").
next(book_preferences, s3, "true", s4).

move(book_preferences, s4, question).
moveConfig(book_preferences, s4, [type=yesno, context='answer_yesno', umVariable=kind_fantasievol]).
text(book_preferences, s4, "Verzin jij weleens zelf verhalen?").
next(book_preferences, s4, "answer_yes", s4y).
next(book_preferences, s4, "answer_no", s4n).
next(book_preferences, s4, "answer_dontknow", s5).
next(book_preferences, s4, "fail", s5).

move(book_preferences, s4y, say).
text(book_preferences, s4y, "Ik verzin ook graag zelf verhalen. Dan kan ik precies bedenken wat ik zelf in een boek zou willen.").
next(book_preferences, s4y, "true", s5).

move(book_preferences, s4n, say).
text(book_preferences, s4n, "Oh! Ik denk dat je dat goed zou kunnen!").
next(book_preferences, s4n, "true", s5).

move(book_preferences, s5, say).
text(book_preferences, s5, "Laten we het samen proberen!").
next(book_preferences, s5, "true", s6).

move(book_preferences, s6, say).
text(book_preferences, s6, "Waar zal het verhaal over gaan? Bijvoorbeeld over iets echts zoals het schoolleven, vriendschap, familie, dieren, of voetbal").
next(book_preferences, s6, "true", s7).

move(book_preferences, s7, say).
text(book_preferences, s7, "Of juist iets spannends zoals dagboeken, geheimen, verdwijningen, diefstal").
next(book_preferences, s7, "true", s8).

move(book_preferences, s8, say).
text(book_preferences, s8, "Of, misschien wel, verliefdheid.").
next(book_preferences, s8, "true", s9).

move(book_preferences, s9, say).
text(book_preferences, s9, "Of juist iets magisch of avontuurlijks, zoals buitenaardse wezens, draken, ridders, vampiers, zeerovers, vikingen, of monsters").
next(book_preferences, s9, "true", s10).

move(book_preferences, s10, question).
moveConfig(book_preferences, s10, [type=input, context="book_subject", options=['schoolleven', 'vriendschap', 'geheimen','magie', 'dieren', 'buitenaardse wezens'], umVariable=preferred_book_subject]).
text(book_preferences, s10, "Waar moet het verhaal over gaan?").
next(book_preferences, s10, "success", s11).
next(book_preferences, s10, "fail", s11).

move(book_preferences, s11, say).
text(book_preferences, s11, "Dat is een goed onderwerp voor een verhaal!").
next(book_preferences, s11, "true", s12).

move(book_preferences, s12, continuator).
next(book_preferences, s12, [[umVariable=book_subject, filter=green, values=["_any"]]], s13).
next(book_preferences, s12, "true", s13f).

move(book_preferences, s13, question).
moveConfig(book_preferences, s13, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(book_preferences, s13, "Waarom vind je %book_subject% een interessant onderwerp?").
next(book_preferences, s13, "success", s14).
next(book_preferences, s13, "fail", s14).

move(book_preferences, s13f, question).
moveConfig(book_preferences, s13f, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(book_preferences, s13f, "Waarom je dat een interessant onderwerp?").
next(book_preferences, s13f, "success", s14).
next(book_preferences, s13f, "fail", s14).

move(book_preferences, s14, say).
text(book_preferences, s14, "Bizar!").
next(book_preferences, s14, "true", s15).

move(book_preferences, s15, say).
text(book_preferences, s15, "Laten we nu een plek bedenken waar het verhaal zich afspeelt.").
next(book_preferences, s15, "true", s16).

move(book_preferences, s16, say).
text(book_preferences, s16, "Je kan kiezen uit: op school, een stad in Nederland, in het bos, of een sprookjesland of ruimteschip.").
next(book_preferences, s16, "true", s17).

move(book_preferences, s17, question).
moveConfig(book_preferences, s17, [type=input, context="book_place", options=['school', 'stad', 'bos','sprookjesland', 'ruimteschip'], fast=yes, umVariable=preferred_book_place]).
text(book_preferences, s17, "Waar speelt het verhaal zich af?").
next(book_preferences, s17, "success", s18).
next(book_preferences, s17, "fail", s21).

move(book_preferences, s18, say).
text(book_preferences, s18, "Goeie!").
next(book_preferences, s18, "true", s19).

move(book_preferences, s19, continuator).
next(book_preferences, s19, [[umVariable=preferred_book_place, filter=green, values=["school"]]], s19school).
next(book_preferences, s19, [[umVariable=preferred_book_place, filter=green, values=["stad"]]], s19stad).
next(book_preferences, s19, [[umVariable=preferred_book_place, filter=green, values=["bos"]]], s19bos).
next(book_preferences, s19, [[umVariable=preferred_book_place, filter=green, values=["sprookjesland"]]], s19sprookjesland).
next(book_preferences, s19, [[umVariable=preferred_book_place, filter=green, values=["ruimteschip"]]], s19ruimteschip).
next(book_preferences, s19, "true", s21).

move(book_preferences, s19school, question).
moveConfig(book_preferences, s19school, [type=input, context="book_place_school", options=['hier', 'andere'], fast=yes, umVariable=preferred_book_place_supplement]).
text(book_preferences, s19school, "Hier op school of een andere?").
next(book_preferences, s19school, "success", s20).
next(book_preferences, s19school, "fail", s21).

move(book_preferences, s19stad, question).
moveConfig(book_preferences, s19stad, [type=input, context="city", options=['Amstelveen', 'Bergen', 'Amsterdam', 'Utrecht', 'Den Haag', 'Rotterdam'], fast=yes, umVariable=preferred_book_place_supplement]).
text(book_preferences, s19stad, "Welke stad lijkt je leuk?").
next(book_preferences, s19stad, "success", s20).
next(book_preferences, s19stad, "fail", s21).

move(book_preferences, s19bos, question).
moveConfig(book_preferences, s19bos, [type=input, context="book_place_bos", options=['donker', 'open'], fast=yes, umVariable=preferred_book_place_supplement]).
text(book_preferences, s19bos, "In een donker bos of een open bos?").
next(book_preferences, s19bos, "success", s20).
next(book_preferences, s19bos, "fail", s21).

move(book_preferences, s19sprookjesland, question).
moveConfig(book_preferences, s19sprookjesland, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=preferred_book_place_supplement]).
text(book_preferences, s19sprookjesland, "Hoe heet het sprookjesland?").
next(book_preferences, s19sprookjesland, "success", s20).
next(book_preferences, s19sprookjesland, "fail", s21).

move(book_preferences, s19ruimteschip, question).
moveConfig(book_preferences, s19ruimteschip, [type=input, context="book_place_ruimteschip", options=['dichtbij', 'ver'], fast=yes, umVariable=preferred_book_place_supplement]).
text(book_preferences, s19ruimteschip, "En vliegt het ruimteschip dichtbij de aarde of juist ver weg in het heelal?").
next(book_preferences, s19ruimteschip, "success", s20).
next(book_preferences, s19ruimteschip, "fail", s21).

move(book_preferences, s20, say).
text(book_preferences, s20, "Wederom Bizar!").
next(book_preferences, s20, "true", s21).

move(book_preferences, s21, say).
text(book_preferences, s21, "Je mag nu zelf het begin van een verhaal bedenken.").
next(book_preferences, s21, "true", s22).

move(book_preferences, s22, continuator).
next(book_preferences, s22, [[umVariable=book_subject, filter=green, values=["_any"]]], s22book_subject).
next(book_preferences, s22, "true", s23).

move(book_preferences, s22book_subject, say).
text(book_preferences, s22book_subject, "Het verhaal gaat over %preferred_book_subject%").
next(book_preferences, s22book_subject, "true", s23).

move(book_preferences, s23, continuator).
next(book_preferences, s23, [[umVariable=preferred_book_place, filter=green, values=["school"]], [umVariable=preferred_book_place_supplement, filter=green, values=["hier"]]], s23schoolhier).
next(book_preferences, s23, [[umVariable=preferred_book_place, filter=green, values=["school"]], [umVariable=preferred_book_place_supplement, filter=green, values=["andere"]]], s23schoolandere).
next(book_preferences, s23, [[umVariable=preferred_book_place, filter=green, values=["school"]]], s23school).
next(book_preferences, s23, [[umVariable=preferred_book_place, filter=green, values=["stad"]], [umVariable=preferred_book_place_supplement, filter=green, values=["_any"]]], s23stad_bekend).
next(book_preferences, s23, [[umVariable=preferred_book_place, filter=green, values=["stad"]]], s23stad_onbekend).
next(book_preferences, s23, [[umVariable=preferred_book_place, filter=green, values=["bos"]], [umVariable=preferred_book_place_supplement, filter=green, values=["_any"]]], s23bos_bekend).
next(book_preferences, s23, [[umVariable=preferred_book_place, filter=green, values=["bos"]]], s23bos_onbekend).
next(book_preferences, s23, [[umVariable=preferred_book_place, filter=green, values=["sprookjesland"]]], s23sprookjesland).
next(book_preferences, s23, [[umVariable=preferred_book_place, filter=green, values=["ruimteschip"]], [umVariable=preferred_book_place_supplement, filter=green, values=["_any"]]], s23ruimteschip_bekend).
next(book_preferences, s23, [[umVariable=preferred_book_place, filter=green, values=["ruimteschip"]]], s23ruimteschip_onbekend).
next(book_preferences, s23, "true", s24).

move(book_preferences, s23schoolhier, say).
text(book_preferences, s23schoolhier, "en het speelt zich af hier op school.").
next(book_preferences, s23schoolhier, "true", s24).

move(book_preferences, s23schoolandere, say).
text(book_preferences, s23schoolandere, "en het speelt zich af op een andere school.").
next(book_preferences, s23schoolandere, "true", s24).

move(book_preferences, s23school, say).
text(book_preferences, s23school, "en het speelt zich af op school.").
next(book_preferences, s23school, "true", s24).

move(book_preferences, s23stad_bekend, say).
text(book_preferences, s23stad_bekend, "en het speelt zich af in %preferred_book_place_supplement%.").
next(book_preferences, s23stad_bekend, "true", s24).

move(book_preferences, s23stad_onbekend, say).
text(book_preferences, s23stad_onbekend, "en het speelt zich in een stad.").
next(book_preferences, s23stad_onbekend, "true", s24).

move(book_preferences, s23bos_bekend, say).
text(book_preferences, s23bos_bekend, "en het speelt zich af in een %preferred_book_place_supplement% bos.").
next(book_preferences, s23bos_bekend, "true", s24).

move(book_preferences, s23bos_onbekend, say).
text(book_preferences, s23bos_onbekend, "en het speelt zich in het bos.").
next(book_preferences, s23bos_onbekend, "true", s24).

move(book_preferences, s23sprookjesland, say).
text(book_preferences, s23sprookjesland, "en het speelt zich af in een sprookjesland.").
next(book_preferences, s23sprookjesland, "true", s24).

move(book_preferences, s23ruimteschip_bekend, say).
text(book_preferences, s23ruimteschip_bekend, "en het speelt zich af op een ruimteschip, heel %preferred_book_place_supplement% van hier.").
next(book_preferences, s23ruimteschip_bekend, "true", s24).

move(book_preferences, s23ruimteschip_onbekend, say).
text(book_preferences, s23ruimteschip_onbekend, "en het speelt zich af op een ruimteschip.").
next(book_preferences, s23ruimteschip_onbekend, "true", s24).

move(book_preferences, s24, say).
text(book_preferences, s24, "Alles mag in jouw verhaal.").
next(book_preferences, s24, "true", s25).

move(book_preferences, s25, say).
text(book_preferences, s25, "Denk er maar even kort over na. Druk om mijn teen onder het groene lampje als je klaar bent om het te vertellen.").
leds(book_preferences, s25, direct, ["RightFootLeds"], ["green"]).
moveConfig(book_preferences, s25, [eventListener=['true'='RightBumperPressed']]).
next(book_preferences, s25, "true", s26).

move(book_preferences, s26, question).
moveConfig(book_preferences, s26, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=verhaal_1]).
text(book_preferences, s26, "Vertel het begin van je verhaal maar.").
leds(book_preferences, s26, reset).
next(book_preferences, s26, "success", s27).
next(book_preferences, s26, "fail", s27).

move(book_preferences, s27, say).
text(book_preferences, s27, "Bizar!").
next(book_preferences, s27, "true", s28).

move(book_preferences, s28, question).
moveConfig(book_preferences, s28, [type=yesno, context='answer_yesno', umVariable=verhaal_meer]).
text(book_preferences, s28, "Wil je er nog wat aan toevoegen?").
next(book_preferences, s28, "answer_yes", s29y).
next(book_preferences, s28, "answer_no", s30).
next(book_preferences, s28, "answer_dontknow", s30).
next(book_preferences, s28, "fail", s30).

move(book_preferences, s29y, question).
moveConfig(book_preferences, s29y, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=verhaal_2]).
text(book_preferences, s29y, "Vertel.").
next(book_preferences, s29y, "success", s30).
next(book_preferences, s29y, "fail", s30).

move(book_preferences, s30, say).
text(book_preferences, s30, "Wauw, dit is echt het begin van een goed verhaal.").
next(book_preferences, s30, "true", s31).

move(book_preferences, s31, say).
text(book_preferences, s31, "Ik vind echt dat jij goed verhalen kan bedenken.").
next(book_preferences, s31, "true", s32).

move(book_preferences, s32, say).
text(book_preferences, s32, "Ik zou willen dat ik het als boek in mijn verzameling had.").
next(book_preferences, s32, "true", s33).

move(book_preferences, s33, say).
text(book_preferences, s33, "Stel dat het echt een boek is, dat je zou lezen.").
next(book_preferences, s33, "true", s34).

move(book_preferences, s34, question).
moveConfig(book_preferences, s34, [type=input, context="book_length", options=['lang', 'kort', 'maakt niet uit'], fast=yes, umVariable=preferred_book_length]).
text(book_preferences, s34, "Zou het boek dan lang of juist kort moeten zijn?").
next(book_preferences, s34, "success", s35).
next(book_preferences, s34, "fail", s35f).

move(book_preferences, s35, say).
text(book_preferences, s35, "%book_length%, oke!").
next(book_preferences, s35, "true", s36).

move(book_preferences, s35f, say).
next(book_preferences, s35f, "true", s36).

move(book_preferences, s36, question).
moveConfig(book_preferences, s36, [type=input, context="book_difficulty", options=['makkelijk', 'normaal', 'uitdagend', 'maakt niet uit'], fast=yes, umVariable=preferred_book_difficulty]).
text(book_preferences, s36, "Zou het boek makkelijk, normaal, of uitdagend moeten zijn?").
next(book_preferences, s36, "success", s37).
next(book_preferences, s36, "fail", s38).

move(book_preferences, s37, say).
text(book_preferences, s37, "%book_difficulty%, prima!").
next(book_preferences, s37, "true", s38).

move(book_preferences, s38, say).
text(book_preferences, s38, "Trouwens, sommige kinderen lezen liever boeken met feitjes in plaats van een verhaal.").
next(book_preferences, s38, "true", s39).

move(book_preferences, s39, say).
text(book_preferences, s39, "Ook fantastisch leuk natuurlijk.").
next(book_preferences, s39, "true", s40).

move(book_preferences, s40, question).
moveConfig(book_preferences, s40, [type=input, context="book_fiction_or_non_fiction", options=['verhaal', 'feitjes', 'maakt niet uit'], fast=yes, umVariable=preferred_book_type]).
text(book_preferences, s40, "Lees jij liever een verhaal, een boek met feitjes, of maakt het niet uit?").
next(book_preferences, s40, "feitjes", s41feitjes).
next(book_preferences, s40, "_others", s44).
next(book_preferences, s40, "fail", s45).

move(book_preferences, s41feitjes, say).
text(book_preferences, s41feitjes, "Ik hou ook erg van feitjes!").
next(book_preferences, s41feitjes, "true", s42feitjes).

move(book_preferences, s42feitjes, say).
text(book_preferences, s42feitjes, "Wist je dat otters elkaas hand vast houden als ze slapen. Schattig hè!").
next(book_preferences, s42feitjes, "true", s43feitjes).

move(book_preferences, s43feitjes, question).
moveConfig(book_preferences, s43feitjes, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=preferred_book_non_fiction_topics]).
text(book_preferences, s43feitjes, "Wat voor feitjes vind je boeiend?").
next(book_preferences, s43feitjes, "success", s44).
next(book_preferences, s43feitjes, "fail", s45).

move(book_preferences, s44, say).
text(book_preferences, s44, "Super, en bizar!").
next(book_preferences, s44, "true", s45).

move(book_preferences, s45, say).
text(book_preferences, s45, "Maar nu even genoeg over boeken!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Goodbye 1			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(goodbye_1_intervention, [type=functional, function=goodbye]).
move(goodbye_1_intervention, s1, say).
text(goodbye_1_intervention, s1, "Zo dat was het weer voor vandaag.").
next(goodbye_1_intervention, s1, "true", s2).

move(goodbye_1_intervention, s2, say).
text(goodbye_1_intervention, s2, "Ik vond het fijn om je een beetje te leren kennen %first_name%.").
next(goodbye_1_intervention, s2, "true", s3).

move(goodbye_1_intervention, s3, question).
moveConfig(goodbye_1_intervention, s3, [type=yesno, context='answer_yesno', umVariable=goodbye1_gezellig]).
text(goodbye_1_intervention, s3, "Vond jij het ook gezellig?").
next(goodbye_1_intervention, s3, 'answer_yes', s4y).
next(goodbye_1_intervention, s3, 'answer_no', s4n).
next(goodbye_1_intervention, s3, 'answer_dontknow', s5).
next(goodbye_1_intervention, s3, 'fail', s5).

move(goodbye_1_intervention, s4y, say).
text(goodbye_1_intervention, s4y, "Wat fijn om te horen.").
next(goodbye_1_intervention, s4y, "true", s5).

move(goodbye_1_intervention, s4n, say).
text(goodbye_1_intervention, s4n, "Volgende keer probeer ik het nog gezelliger te maken.").
next(goodbye_1_intervention, s4n, "true", s5).

move(goodbye_1_intervention, s5, say).
text(goodbye_1_intervention, s5, "Ik ga mijn boekenkast in duiken om een boek speciaal voor jou uit te kiezen").
next(goodbye_1_intervention, s5, "true", s6).

move(goodbye_1_intervention, s6, say).
text(goodbye_1_intervention, s6, "Die neem ik de volgende keer voor je mee.").
next(goodbye_1_intervention, s6, "true", s7).

move(goodbye_1_intervention, s7, say).
text(goodbye_1_intervention, s7, "Ik ben benieuwd wat je er van gaat vinden!").
next(goodbye_1_intervention, s7, "true", s8).

move(goodbye_1_intervention, s8, say).
text(goodbye_1_intervention, s8, "Doei %first_name%").
next(goodbye_1_intervention, s8, "true", s9).

move(goodbye_1_intervention, s9, say).
audio(goodbye_1_intervention, s9, id, handshake_sound).
anim(goodbye_1_intervention, s9, id, handshake_motion).


