%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	     Session 2: Implementation Intension           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Intervention			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

move(implementation_intention, s1, say).
text(implementation_intention,  s1, "Ik zal je een geheimpje vertellen.").
next(implementation_intention,  s1, "true",  s2).

move(implementation_intention, s2, say).
text(implementation_intention,  s2, "Ik heb een speciale truuk waarmee jij makkelijker kan lezen!").
next(implementation_intention,  s2, "true",  s3).

move(implementation_intention, s3, question).
moveConfig(implementation_intention, s3, [type=yesno, context='answer_yesno']).
text(implementation_intention,  s3, "Heb jij wel eens dat je van plan bent om te lezen, maar dat je het toch niet doet?").
next(implementation_intention, s3, 'answer_yes', s4y).
next(implementation_intention, s3, 'answer_no', s4n).
next(implementation_intention, s3, 'answer_dontknow', s4d).
next(implementation_intention, s3, 'fail', s4f).

move(implementation_intention, s4y, say).
text(implementation_intention,  s4y, "Het is ook lastig om je aan zoiets te houden.").
next(implementation_intention, s4y, 'true', s5y).

move(implementation_intention, s5y, say).
text(implementation_intention,  s5y, "Soms vergeet je het, kom je er niet aan toe, of heb je op dat moment geen zin.").
next(implementation_intention, s5y, 'true', s6y).

move(implementation_intention, s6y, say).
text(implementation_intention,  s6y, "Gelukkig helpt mijn speciale truuk hier goed bij!").
next(implementation_intention, s6y, 'true', s8).

move(implementation_intention, s4n, say).
text(implementation_intention,  s4n, "Wat fijn om te horen!").
next(implementation_intention, s4n, 'true', s5n).

move(implementation_intention, s5n, say).
text(implementation_intention,  s5n, "Ook bij mensen die zich goed aan hun eigen plannen kunnen houden helpt mijn truuk.").
next(implementation_intention, s5n, 'true', s6n).

move(implementation_intention, s6n, say).
text(implementation_intention,  s6n, "Zo hoef je minder na te denken over wanneer je wilt lezen.").
next(implementation_intention, s6n, 'true', s7n).

move(implementation_intention, s7n, say).
text(implementation_intention,  s7n, "Dan gaat het meer van zelf.").
next(implementation_intention, s7n, 'true', s8).

move(implementation_intention, s4d, say).
text(implementation_intention,  s4d, "Nee, snap ik!").
next(implementation_intention, s4d, 'true', s5df).

move(implementation_intention, s4f, say).
text(implementation_intention,  s4f, "Oh, oké.").
next(implementation_intention, s4f, 'true', s5df).

move(implementation_intention, s5df, say).
text(implementation_intention,  s5df, "Mijn truuk werkt bij mensen die hier moeite mee hebben.").
next(implementation_intention, s5df, 'true', s6df).

move(implementation_intention, s6df, say).
text(implementation_intention,  s6df, "Maar het helpt ook mensen die er juist geen moeite mee hebben.").
next(implementation_intention, s6df, 'true', s8).

move(implementation_intention, s8, question).
moveConfig(implementation_intention, s8, [type=yesno, context='answer_yesno']).
text(implementation_intention,  s8, "Wil je ontdekken wat mijn geheime truuk is?").
next(implementation_intention, s8, 'answer_yes', s9y).
next(implementation_intention, s8, 'answer_no', s9n).
next(implementation_intention, s8, 'answer_dontknow', s9d).
next(implementation_intention, s8, 'fail', s9f).

move(implementation_intention, s9y, say).
text(implementation_intention,  s9y, "Leuk! Ik ben blij dat ik het aan jou mag leren.").
next(implementation_intention, s9y, 'true', s11).

move(implementation_intention, s9n, say).
text(implementation_intention,  s9n, "Ah toe, laten we het toch proberen!").
next(implementation_intention, s9n, 'true', s10n).

move(implementation_intention, s10n, say).
text(implementation_intention,  s10n, "Ik beloof dat het niet moeilijk is en nog leuk ook!").
next(implementation_intention, s10n, 'true', s11).

move(implementation_intention, s9d, say).
text(implementation_intention,  s9d, "Laten we het anders gewoon proberen.").
next(implementation_intention, s9d, 'true', s11).

move(implementation_intention, s9f, say).
text(implementation_intention,  s9f, "Ik begreep dat niet helemaal, maar laten we het gewoon doen.").
next(implementation_intention, s9f, 'true', s11).

move(implementation_intention, s11, say).
text(implementation_intention,  s11, "De truuk heet: Het Leeskompas.").
next(implementation_intention, s11, 'true', s12).

move(implementation_intention, s12, say).
text(implementation_intention,  s12, "Het heet zo omdat je er je leesplannen mee kan navigeren.").
next(implementation_intention, s12, 'true', s13).

move(implementation_intention, s13, say).
text(implementation_intention,  s13, "Wij gaan ons Leeskompas maken met een boekenlegger.").
next(implementation_intention, s13, 'true', s14a).

move(implementation_intention, s14a, say).
text(implementation_intention,  s14a, "Kijk maar goed onder de blauwe standaard.").
next(implementation_intention, s14a, 'true', s14).

move(implementation_intention, s14, say).
text(implementation_intention,  s14, "Daar liggen 2 verschillende boekenleggers.").
next(implementation_intention, s14, 'true', s15).

move(implementation_intention, s15, say).
text(implementation_intention,  s15, "Kijk maar even, kies diegene die je de mooiste vind, en druk op mijn teen als je gekozen hebt.").
moveConfig(implementation_intention, s15, [eventListener=['true'='RightBumperPressed']]).
leds(implementation_intention, s15, direct, ["RightFootLeds"], ["green"]).
next(implementation_intention, s15, 'true', s16).

move(implementation_intention, s16, say).
text(implementation_intention,  s16, "Goede keuze! Pak ook een pen.").
leds(implementation_intention, s16, reset).
next(implementation_intention, s16, 'true', s17).

move(implementation_intention, s17, say).
text(implementation_intention,  s17, "Het Leeskompas helpt je om te plennen hoe laat, waar, en hoeveel paginaas je leest.").
next(implementation_intention, s17, 'true', s18).

move(implementation_intention, s18, say).
text(implementation_intention,  s18, "Om het Leeskompas compleet te maken, gaan we samen deze vier regels invullen.").
next(implementation_intention, s18, 'true', s19).

move(implementation_intention, s19, say).
text(implementation_intention,  s19, "Ik heb de mijne ook meegenomen als voorbeeld, in het boek wat ik nu aan het lezen ben.").
next(implementation_intention, s19, 'true', s20).

move(implementation_intention, s20, say).
text(implementation_intention, s20, "Pak hem maar uit mijn boek. Je mag even spieken hoe ik het heb gedaan als voorbeeld.").
next(implementation_intention, s20, 'true', s20a).

move(implementation_intention, s20a, say).
text(implementation_intention,  s20a, "Als eerste vul je natuurlijk je eigen naam in.").
next(implementation_intention, s20a, 'true', s20b).

move(implementation_intention, s20b, say).
text(implementation_intention,  s20b, "Schrijf maar op, dan weet iedereen dat deze boekenlegger van jou is.").
next(implementation_intention, s20b, 'true', s20c).

move(implementation_intention, s20c, say).
text(implementation_intention,  s20c, "Druk op mijn teen onder het groene lampje als je klaar bent.").
moveConfig(implementation_intention, s20c, [eventListener=['true'='RightBumperPressed']]).
leds(implementation_intention, s20c, direct, ["RightFootLeds"], ["green"]).
next(implementation_intention, s20c, 'true', s21).

move(implementation_intention, s21, say).
text(implementation_intention,  s21, "Top! Nu begint het Leeskompas.").
leds(implementation_intention, s21, reset).
next(implementation_intention, s21, 'true', s22).

move(implementation_intention, s22, say).
text(implementation_intention, s22, "Eerst vul je in hoe laat je gaat lezen.").
next(implementation_intention, s22, 'true', s23).

move(implementation_intention, s23, say).
text(implementation_intention, s23, "Ik lees bijvoorbeeld elke dag om 5 uur, na mijn middagsnack en voor het avondeten.").
next(implementation_intention, s23, 'true', s23a).

move(implementation_intention, s23a, say).
text(implementation_intention, s23a, "Vul maar een tijd in waarop jij iedere dag wilt lezen.").
next(implementation_intention, s23a, 'true', s23b).

move(implementation_intention, s23b, say).
text(implementation_intention, s23b, "Als je dat hebt gedaan, kun je op mijn teen drukken onder het groene lampje.").
moveConfig(implementation_intention, s23b, [eventListener=['true'='RightBumperPressed']]).
leds(implementation_intention, s23b, direct, ["RightFootLeds"], ["green"]).
next(implementation_intention, s23b, 'true', s23c).

move(implementation_intention, s23c, say).
leds(implementation_intention, s23c, reset).
text(implementation_intention, s23c, "Goede keuze! In het volgende gedeelte vul je in waar je graag zou willen lezen.").
next(implementation_intention, s23c, 'true', s24).

move(implementation_intention, s24, say).
text(implementation_intention, s24, "Ik lees bijvoorbeeld graag in mijn oplaadstoel, in mijn eigen comfortabele leeshoekje, waar ik heerlijk kan ontspannen.").
next(implementation_intention, s24, 'true', s24a).

move(implementation_intention, s24a, say).
text(implementation_intention, s24a, "En jij? Waar zou jij graag willen lezen op jouw gekozen moment?").
next(implementation_intention, s24a, 'true', s24b).

move(implementation_intention, s24b, say).
text(implementation_intention, s24b, "Vul maar in en druk op mijn teen als je klaar bent.").
moveConfig(implementation_intention, s24b, [eventListener=['true'='RightBumperPressed']]).
leds(implementation_intention, s24b, direct, ["RightFootLeds"], ["green"]).
next(implementation_intention, s24b, 'true', s24c).

move(implementation_intention, s24c, say).
leds(implementation_intention, s24c, reset).
text(implementation_intention, s24c, "Nu vul je je doel in, namelijk hoeveel paginaas je gaat lezen op jouw moment en plek.").
next(implementation_intention, s24c, 'true', s25).

move(implementation_intention, s25, say).
text(implementation_intention, s25, "Ik ga bijvoorbeeld 7 bladzijden lezen.").
next(implementation_intention, s25, 'true', s25a).

move(implementation_intention, s25a, say).
text(implementation_intention, s25a, "Vul maar in hoeveel bladzijden jij gaat lezen en druk op mijn teen als je klaar bent.").
moveConfig(implementation_intention, s25a, [eventListener=['true'='RightBumperPressed']]).
leds(implementation_intention, s25a, direct, ["RightFootLeds"], ["green"]).
next(implementation_intention, s25a, 'true', s25b).

move(implementation_intention, s25b, say).
leds(implementation_intention, s25b, reset).
text(implementation_intention, s25b, "Zo, dat plan ziet er goed uit!").
next(implementation_intention, s25b, 'true', s26).

move(implementation_intention, s26, say).
text(implementation_intention, s26, "Maar weet je, zelfs de beste ontdekkingsreizigers moeten soms hun plannen aanpassen.").
next(implementation_intention, s26, 'true', s27).

move(implementation_intention, s27, say).
text(implementation_intention, s27, "Daarom heb ik een ander plan voor die dagen dat ik eigenlijk echt geen zin heb.").
next(implementation_intention, s27, 'true', s27a).

move(implementation_intention, s27a, say).
text(implementation_intention, s27a, "Dan ga ik toch minstens 1 bladzijde lezen.").
next(implementation_intention, s27a, 'true', s27b).

move(implementation_intention, s27b, say).
text(implementation_intention, s27b, "Hoeveel bladzijden ga jij lezen als je een keer echt geen zin hebt?").
next(implementation_intention, s27b, 'true', s28).

move(implementation_intention, s28, say).
text(implementation_intention, s28, "Vul maar in, en druk op mijn teen als je klaar bent..").
moveConfig(implementation_intention, s28, [eventListener=['true'='RightBumperPressed']]).
leds(implementation_intention, s28, direct, ["RightFootLeds"], ["green"]).
next(implementation_intention, s28, 'true', s29).

move(implementation_intention, s29, question).
moveConfig(implementation_intention, s29, [type=yesno, context='answer_yesno']).
text(implementation_intention,  s29, "Is alles gelukt?").
leds(implementation_intention, s29, reset).
next(implementation_intention, s29, 'answer_yes', s30y).
next(implementation_intention, s29, 'answer_no', s30n).
next(implementation_intention, s29, 'answer_dontknow', s30n).
next(implementation_intention, s29, 'fail', s30n).

move(implementation_intention, s30y, say).
text(implementation_intention,  s30y, "Fantastisch, goed gedaan, %first_name%.").
next(implementation_intention, s30y, "true", s30n_1).

move(implementation_intention, s30n, say).
text(implementation_intention, s30n, "Geen zorgen, het hoeft niet meteen perfect. Je kunt er thuis nog aan werken en het afmaken.").
next(implementation_intention, s30n, "true", s30n_1).

move(implementation_intention, s30n_1, question).
moveConfig(implementation_intention, s30n_1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(implementation_intention, s30n_1, "Lijkt het jou een goed plan").
next(implementation_intention, s30n_1, "success", s31).
next(implementation_intention, s30n_1, "fail", s31).

move(implementation_intention, s31, say).
text(implementation_intention, s31, "Bizar! Dit kompas opent de deur naar een wereld vol avonturen. En elke keer als je een bladzijde omslaat, begin je aan een nieuwe ontdekkingsreis.").
next(implementation_intention, s31, "true", s32).

move(implementation_intention, s32, say).
text(implementation_intention, s32, "Hopelijk vind je je nieuwe boekenlegger leuk en komt deze goed van pas voor het boek dat je straks gaat lezen.").
next(implementation_intention, s32, "true", s33).

move(implementation_intention, s33, say).
text(implementation_intention, s33, "Ik ben zo benieuwd naar alle verhalen die je gaat beleven en de schatten die je gaat vinden.").
next(implementation_intention, s33, "true", s34).

move(implementation_intention, s34, say).
text(implementation_intention, s34, "Veel plezier op je leesavontuur, stoere avonturier!").


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Control				   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(implementation_intention_control_control, [type=book, function=presentation]).
move(implementation_intention_control, s1, say).
text(implementation_intention_control,  s1, "Ik zal je een geheimpje vertellen.").
next(implementation_intention_control,  s1, "true",  s2).

move(implementation_intention_control, s2, say).
text(implementation_intention_control,  s2, "Ik heb een speciale truuk waarmee jij makkelijker kan lezen!").
next(implementation_intention_control,  s2, "true",  s3).

move(implementation_intention_control, s3, say).
text(implementation_intention_control,  s3, "Veel mensen hebben weleens dat ze van plan zijn om te lezen, maar het toch niet doen.").
next(implementation_intention_control,  s3, "true",  s4).

move(implementation_intention_control, s4, say).
text(implementation_intention_control,  s4, "Het is ook lastig om je aan zoiets te houden.").
next(implementation_intention_control,  s4, "true",  s5).

move(implementation_intention_control, s5, say).
text(implementation_intention_control,  s5, "Soms vergeet je het, kom je er niet aan toe, of heb je op dat moment geen zin.").
next(implementation_intention_control,  s5, "true",  s6).

move(implementation_intention_control, s6, say).
text(implementation_intention_control,  s6, "Gelukkig helpt mijn speciale truuk hier goed bij!").
next(implementation_intention_control,  s6, "true",  s7).

move(implementation_intention_control, s7, say).
text(implementation_intention_control,  s7, "Ook bij mensen die zich goed aan hun eigen plannen kunnen houden helpt mijn truuk.").
next(implementation_intention_control,  s7, "true",  s8).

move(implementation_intention_control, s8, say).
text(implementation_intention_control,  s8, "Zo hoef je minder na te denken over wanneer je wilt lezen.").
next(implementation_intention_control,  s8, "true",  s9).

move(implementation_intention_control, s9, say).
text(implementation_intention_control,  s9, "Dan gaat het meer van zelf.").
next(implementation_intention_control,  s9, "true",  s10).

move(implementation_intention_control, s10, say).
text(implementation_intention_control,  s10, "De truuk heet: Het Leeskompas.").
next(implementation_intention_control,  s10, "true",  s11).

move(implementation_intention_control, s11, say).
text(implementation_intention_control,  s11, "Het heet zo omdat je er je leesplannen mee kan navigeren.").
next(implementation_intention_control,  s11, "true",  s12).

move(implementation_intention_control, s12, say).
text(implementation_intention_control,  s12, "Kijk maar goed onder de blauwe standaard.").
next(implementation_intention_control, s12, 'true', s13).

move(implementation_intention_control, s13, say).
text(implementation_intention_control,  s13, "Voor je liggen 2 verschillende boekenleggers.").
next(implementation_intention_control,  s13, "true",  s14).

move(implementation_intention_control, s14, say).
text(implementation_intention_control,  s14, "Kijk maar even, kies diegene die je de mooiste vind, en druk op mijn teen als je gekozen hebt.").
moveConfig(implementation_intention_control, s14, [eventListener=['true'='RightBumperPressed']]).
leds(implementation_intention_control, s14, direct, ["RightFootLeds"], ["green"]).
next(implementation_intention_control, s14, 'true', s16).

move(implementation_intention_control, s16, say).
text(implementation_intention_control,  s16, "Het Leeskompas helpt je om te plennen hoe laat, waar, en hoeveel paginaas je leest.").
leds(implementation_intention_control, s16, reset).
next(implementation_intention_control,  s16, "true",  s17).

move(implementation_intention_control, s17, say).
text(implementation_intention_control,  s17, "Om het Leeskompas compleet te maken, moet je deze vier regels invullen.").
next(implementation_intention_control,  s17, "true",  s18).

move(implementation_intention_control, s18, say).
text(implementation_intention_control,  s18, "Ik heb er ook een meegenomen als voorbeeld, in het boek wat ik nu aan het lezen ben.").
next(implementation_intention_control,  s18, "true",  s19).

move(implementation_intention_control, s19, say).
text(implementation_intention_control,  s19, "Pak hem maar uit mijn boek. Je mag even spieken op dit voorbeeld.").
next(implementation_intention_control,  s19, "true",  s20).

move(implementation_intention_control, s20, say).
text(implementation_intention_control,  s20, "Als eerste kun je eigen naam invullen.").
next(implementation_intention_control,  s20, "true",  s21).

move(implementation_intention_control, s21, say).
text(implementation_intention_control,  s21, "Dan begint het Leeskompas.").
anim(implementation_intention_control, s21, file, "resources/gestures/head_up.json").
next(implementation_intention_control,  s21, "true",  s22).

move(implementation_intention_control, s22, say).
text(implementation_intention_control,  s22, "Het start met hoe je gaat lezen.").
next(implementation_intention_control,  s22, "true",  s23).

move(implementation_intention_control, s23, say).
text(implementation_intention_control,  s23, "Bijvoorbeeld elke dag om 5 uur, na een middagsnack en voor het avondeten.").
next(implementation_intention_control,  s23, "true",  s24).

move(implementation_intention_control, s24, say).
text(implementation_intention_control,  s24, "In het volgende gedeelte vul je in waar je graag zou willen lezen.").
next(implementation_intention_control,  s24, "true",  s25).

move(implementation_intention_control, s25, say).
text(implementation_intention_control,  s25, "Bijvoorbeeld in een stoel, in je eigen comfortabele leeshoekje, waar je heerlijk kan ontspannen.").
next(implementation_intention_control,  s25, "true",  s26).

move(implementation_intention_control, s26, say).
text(implementation_intention_control,  s26, "Nu vul je je doel in, namelijk hoeveel paginaas je gaat lezen op jouw moment en plek.").
next(implementation_intention_control,  s26, "true",  s27).

move(implementation_intention_control, s27, say).
text(implementation_intention_control,  s27, "Je kan bijvoorbeeld 7 bladzijden lezen").
next(implementation_intention_control,  s27, "true",  s28).

move(implementation_intention_control, s28, say).
text(implementation_intention_control,  s28, "Maar weet je, zelfs de beste ontdekkingsreizigers moeten soms hun plannen aanpassen.").
next(implementation_intention_control,  s28, "true",  s29).

move(implementation_intention_control, s29, say).
text(implementation_intention_control,  s29, "Daarom is het goed om een ander plan te hebben voor die dagen dat je eigenlijk echt geen zin hebt.").
next(implementation_intention_control,  s29, "true",  s30).

move(implementation_intention_control, s30, say).
text(implementation_intention_control,  s30, "Bijvoorbeeld om dan toch minstens 1 bladzijde te leezen.").
next(implementation_intention_control,  s30, "true",  s31).

move(implementation_intention_control, s31, say).
text(implementation_intention_control,  s31, "Je kunt je leeskompas straks thuis of in de klas verder invullen.").
next(implementation_intention_control,  s31, "true",  s32).

move(implementation_intention_control, s32, say).
text(implementation_intention_control, s32, "Dit kompas opent de deur naar een wereld vol avonturen en elke keer als je een bladzijde omslaat, begin je aan een nieuwe ontdekkingsreis.").
next(implementation_intention_control, s32, "true", s33).

move(implementation_intention_control, s33, say).
text(implementation_intention_control, s33, "Hopelijk vind je je nieuwe boekenlegger leuk en komt deze goed van pas voor het boek dat je straks gaat lezen.").
next(implementation_intention_control, s33, "true", s34).

move(implementation_intention_control, s34, say).
text(implementation_intention_control, s34, "Ik ben zo benieuwd naar alle verhalen die je gaat beleven en de schatten die je gaat vinden.").
next(implementation_intention_control, s34, "true", s35).

move(implementation_intention_control, s35, say).
text(implementation_intention_control, s35, "Veel plezier op je leesavontuur, stoere avonturier!").

