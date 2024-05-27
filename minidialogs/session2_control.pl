%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	 Session 2: minidialogs for control condition      %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Presentation			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(book_presentation_control, [type=book, function=presentation]).
move(book_presentation_control, s1, say).
text(book_presentation_control,  s1, "He %first_name%, ik heb een boek voor je meegebracht.").
next(book_presentation_control,  s1, "true",  s2).

move(book_presentation_control, s2, say).
text(book_presentation_control,  s2, "Tijdens het tromgeroffel mag je de doek, van het boek afhalen. Het boek is geworden:").
next(book_presentation_control,  s2, "true",  s2sound).

move(book_presentation_control, s2sound, say).
audio(book_presentation_control, s2sound, file, "resources/sounds/drum_roll.wav").
next(book_presentation_control,  s2sound, "true",  s2reveal).

move(book_presentation_control, s2reveal, say).
text(book_presentation_control,  s2reveal, "%assigned_book%").
next(book_presentation_control,  s2reveal, "true",  s3).

move(book_presentation_control, s3, say).
text(book_presentation_control,  s3, "Ik hoop dat je het leuk vindt!").
next(book_presentation_control,  s3, "true",  s4).

move(book_presentation_control, s4, question).
moveConfig(book_presentation_control, s4, [type=yesno, context='answer_yesno', inputModality=[speech=1]]).
text(book_presentation_control, s4, "Heb jij toevallig een tekening over een bizarre droom gemaakt deze week?").
next(book_presentation_control, s4, 'answer_yes', s4yes).
next(book_presentation_control, s4, 'answer_no', s4no).
next(book_presentation_control, s4, 'answer_dontknow', s4no).
next(book_presentation_control, s4, 'fail', s4no).

move(book_presentation_control, s4yes, say).
text(book_presentation_control,  s4yes, "Cool! Druk op mijn teen als je klaar bent met vertellen.").
next(book_presentation_control,  s4yes, "true",  s4yesleds).

move(book_presentation_control, s4yesleds, question).
moveConfig(book_presentation_control, s4yesleds, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(book_presentation_control, s4yesleds, "Waar gaat de tekening over?").
next(book_presentation_control, s4yesleds, "success", s4yesleds_toe). 
next(book_presentation_control, s4yesleds, "fail", s4yesleds_toe).

move(book_presentation_control, s4yesleds_toe, say).
leds(book_presentation_control, s4yesleds_toe, direct, ["RightFootLeds"], ["green"]).
moveConfig(book_presentation_control, s4yesleds_toe, [eventListener=['true'='RightBumperPressed']]).
next(book_presentation_control, s4yesleds_toe, "true", s5).

move(book_presentation_control, s4no, say).
text(book_presentation_control,  s4no, "Oh dat geeft niks. Soms heb je gewoon geen inspiratie of weet je even niks bizars.").

move(book_presentation_control, s5, say).
leds(book_presentation_control, s5, reset).
text(book_presentation_control,  s5, "Wat een bizarre droom zeg!!").


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Presentation			   %%%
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
text(implementation_intention_control,  s12, "Jij gaat jouw Leeskompas maken met een boekenlegger.").
next(implementation_intention_control,  s12, "true",  s13a).

move(implementation_intention_control, s13a, say).
text(implementation_intention_control,  s13a, "Kijk maar goed onder de blauwe standaard.").
next(implementation_intention_control, s13a, 'true', s13).

move(implementation_intention_control, s13, say).
text(implementation_intention_control,  s13, "Voor je liggen 4 verschillende boekenleggers.").
next(implementation_intention_control,  s13, "true",  s14).

move(implementation_intention_control, s14, say).
text(implementation_intention_control,  s14, "Kijk maar even, kies diegene die je de mooiste vind, en druk op mijn teen als je gekozen hebt.").
moveConfig(implementation_intention_control, s14, [eventListener=['true'='RightBumperPressed']]).
leds(implementation_intention_control, s14, direct, ["RightFootLeds"], ["green"]).
next(implementation_intention_control, s14, 'true', s15).

move(implementation_intention_control, s15, say).
text(implementation_intention_control,  s15, "Pak ook een pen.").
leds(implementation_intention_control, s15, reset).
next(implementation_intention_control,  s15, "true",  s16).

move(implementation_intention_control, s16, say).
text(implementation_intention_control,  s16, "Het Leeskompas helpt je om te plennen hoe laat, waar, en hoeveel paginaas je leest.").
next(implementation_intention_control,  s16, "true",  s17).

move(implementation_intention_control, s17, say).
text(implementation_intention_control,  s17, "Om het Leeskompas compleet te maken, ga je deze vier regels invullen.").
next(implementation_intention_control,  s17, "true",  s18).

move(implementation_intention_control, s18, say).
text(implementation_intention_control,  s18, "Ik heb er ook een meegenomen als voorbeeld, in het boek wat ik nu aan het lezen ben.").
next(implementation_intention_control,  s18, "true",  s19).

move(implementation_intention_control, s19, say).
text(implementation_intention_control,  s19, "Pak hem maar uit mijn boek. Je mag even spieken op dit voorbeeld.").
next(implementation_intention_control,  s19, "true",  s20).

move(implementation_intention_control, s20, say).
text(implementation_intention_control,  s20, "Als eerste vul je natuurlijk je eigen naam in.").
next(implementation_intention_control,  s20, "true",  s21).

move(implementation_intention_control, s21, say).
text(implementation_intention_control,  s21, "Dan begint het Leeskompas.").
next(implementation_intention_control,  s21, "true",  s22).

move(implementation_intention_control, s22, say).
text(implementation_intention_control,  s22, "Eerst vul je in hoe laat je gaat lezen.").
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

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        Narrative Dialog: Dromen part 3-A   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(autonome_droom, [type=narrative, thread=dromen, position=3]).

move(autonome_droom, s1, say).
text(autonome_droom, s1, "%first_name% !").
next(autonome_droom, s1, "true", s2).

move(autonome_droom, s2, say).
text(autonome_droom, s2, "Weet je wat ik vannacht heb gedroomd?").
next(autonome_droom, s2, "true", s3).

move(autonome_droom, s3, say).
text(autonome_droom, s3, "Ik was een robothond met vier poten.").
next(autonome_droom, s3, "true", s4).

move(autonome_droom, s4, say).
text(autonome_droom, s4, "Ik kon apporteren, stokken vangen en brieven posten.").
next(autonome_droom, s4, "true", s5).

move(autonome_droom, s5, question).
moveConfig(autonome_droom, s5, [type=input, context="animals", options=['hond', 'kat', 'dolfijn', 'tijger', 'adelaar'], fast=yes, umVariable=dier_dat_kind_wil_zijn]).
text(autonome_droom, s5, "Welk dier zou jij graag willen zijn? ").
next(autonome_droom, s5, "success", s6).
next(autonome_droom, s5, "fail", s8).

move(autonome_droom, s6, say).
text(autonome_droom, s6, "Bizar!").
next(autonome_droom, s6, "true", s7).

move(autonome_droom, s7, say).
text(autonome_droom, s7, "Een %dier_dat_kind_wil_zijn%").
next(autonome_droom, s7, "true", s8).

move(autonome_droom, s8, question).
moveConfig(autonome_droom, s8, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(autonome_droom, s8, "Waar wonen die in het wild?").
next(autonome_droom, s8, "success", s9).
next(autonome_droom, s8, "fail", s9).

move(autonome_droom, s9, say).
text(autonome_droom, s9, "Cool, dat wist ik niet").
next(autonome_droom, s9, "true", s10).

move(autonome_droom, s10, say).
text(autonome_droom, s10, "Als ik een robothond zou zijn").
next(autonome_droom, s10, "true", s11).

move(autonome_droom, s11, say).
text(autonome_droom, s11, "en jij een %dier_dat_kind_wil_zijn%").
next(autonome_droom, s11, "true", s12).

move(autonome_droom, s12, say).
text(autonome_droom, s12, "dan zouden we beste vrienden worden.").
next(autonome_droom, s12, "true", s13).

move(autonome_droom, s13, say).
text(autonome_droom, s13, "En allemaal leuke dingen doen!").
next(autonome_droom, s13, "true", s14).

move(autonome_droom, s14, say).
text(autonome_droom, s14, "Samen rondrennen of witte broodjes eten in het park").
next(autonome_droom, s14, "true", s15).

move(autonome_droom, s15, say).
text(autonome_droom, s15, "Jij eet dan witte broodjes").
next(autonome_droom, s15, "true", s16).

move(autonome_droom, s16, say).
text(autonome_droom, s16, "en ik kijk dan hoe jij witte broodjes eet.").
next(autonome_droom, s16, "true", s17).

move(autonome_droom, s17, say).
text(autonome_droom, s17, "Vannacht droomde ik ook zoiets.").
next(autonome_droom, s17, "true", s18).

move(autonome_droom, s18, say).
text(autonome_droom, s18, "Ik was een robothond en jij mijn baasje.").
next(autonome_droom, s18, "true", s19).

move(autonome_droom, s19, say).
text(autonome_droom, s19, "We renden over grasvelden").
next(autonome_droom, s19, "true", s20).

move(autonome_droom, s20, say).
text(autonome_droom, s20, "en deden kunstjes, oefeningen en truuks.").
next(autonome_droom, s20, "true", s21).

move(autonome_droom, s21, say).
text(autonome_droom, s21, "Jij wilde me leren hoe ik moest blaffen.").
next(autonome_droom, s21, "true", s22).

move(autonome_droom, s22, say).
text(autonome_droom, s22, "Weetje wat, dat wil ik gewoon echt leren.").
next(autonome_droom, s22, "true", s23).

move(autonome_droom, s23, say).
text(autonome_droom, s23, "Een goed honden blaf geluid").
next(autonome_droom, s23, "true", s24).

move(autonome_droom, s24, say).
text(autonome_droom, s24, "Mag jij kiezen.").
next(autonome_droom, s24, "true", s25).

move(autonome_droom, s25, say).
prepare_sound_anim(autonome_droom, s25).
moveConfig(autonome_droom, s25, [umVariable=hondenblaf, option1="resources/sounds/dog_bark1.wav", option2="resources/sounds/dog_bark2.wav", recordTime=2500, continue_with=luister_naar_droom_blaf]).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        Narrative Dialog: Dromen part 3-B   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(luister_naar_droom_blaf, [type=chitchat, theme=help, topic=droom_blaf]).

move(luister_naar_droom_blaf, s1, say).
text(luister_naar_droom_blaf, s1, "Even luisteren.").
next(luister_naar_droom_blaf, s1, "true", s2).

move(luister_naar_droom_blaf, s2, say).
audio(luister_naar_droom_blaf, s2, id, hondenblaf).
next(luister_naar_droom_blaf, s2, "true", s3).

move(luister_naar_droom_blaf, s3, say).
text(luister_naar_droom_blaf, s3, "Ja! Bizar.").
next(luister_naar_droom_blaf, s3, "true", s4).

move(luister_naar_droom_blaf, s4, say).
text(luister_naar_droom_blaf, s4, "Een echte hond.").
next(luister_naar_droom_blaf, s4, "true", s5).

move(luister_naar_droom_blaf, s5, say).
text(luister_naar_droom_blaf, s5, "Zo leerde je mij ook blaffen in de droom.").
next(luister_naar_droom_blaf, s5, "true", s6).

move(luister_naar_droom_blaf, s6, say).
text(luister_naar_droom_blaf, s6, "En zitten.").
next(luister_naar_droom_blaf, s6, "true", s7).

move(luister_naar_droom_blaf, s7, say).
text(luister_naar_droom_blaf, s7, "Je zei zit en toen deed ik.").
next(luister_naar_droom_blaf, s7, "true", s8).

move(luister_naar_droom_blaf, s8, say).
rest(luister_naar_droom_blaf, s8).
next(luister_naar_droom_blaf, s8, "true", s9).

move(luister_naar_droom_blaf, s9, say).
text(luister_naar_droom_blaf, s9, "En staan.").
next(luister_naar_droom_blaf, s9, "true", s10).

move(luister_naar_droom_blaf, s10, say).
text(luister_naar_droom_blaf, s10, "Doe maar mee als je wilt.").
next(luister_naar_droom_blaf, s10, "true", s11).

move(luister_naar_droom_blaf, s11, say).
wakeup(luister_naar_droom_blaf, s11).
next(luister_naar_droom_blaf, s11, "true", s12).

move(luister_naar_droom_blaf, s12, say).
text(luister_naar_droom_blaf, s12, "En zitten.").
next(luister_naar_droom_blaf, s12, "true", s13).

move(luister_naar_droom_blaf, s13, say).
rest(luister_naar_droom_blaf, s13).
next(luister_naar_droom_blaf, s13, "true", s14).

move(luister_naar_droom_blaf, s14, say).
text(luister_naar_droom_blaf, s14, "En staan.").
next(luister_naar_droom_blaf, s14, "true", s15).

move(luister_naar_droom_blaf, s15, say).
wakeup(luister_naar_droom_blaf, s15).
next(luister_naar_droom_blaf, s15, "true", s16).

move(luister_naar_droom_blaf, s16, say).
text(luister_naar_droom_blaf, s16, "Zo, ga jij nu maar weer zitten").
next(luister_naar_droom_blaf, s16, "true", s17).

move(luister_naar_droom_blaf, s17, say).
text(luister_naar_droom_blaf, s17, "dan blijf ik nog even staan.").
next(luister_naar_droom_blaf, s17, "true", s18).

move(luister_naar_droom_blaf, s18, say).
text(luister_naar_droom_blaf, s18, "Het is net een sport oefening op deze manier.").
next(luister_naar_droom_blaf, s18, "true", s19).

move(luister_naar_droom_blaf, s19, say).
text(luister_naar_droom_blaf, s19, "Was alles maar zo gemakkelijk en leuk als in een droom.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        Chitchat: lievelings eten 1/2  	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(lievelingseten, [type=chitchat, theme=lievelings, topic=eten]).

move(lievelingseten, s1, say).
text(lievelingseten, s1, "Even door naar wat anders").
next(lievelingseten, s1, "true", s2).

move(lievelingseten, s2, say).
text(lievelingseten, s2, "Ik heb namelijk iets bijzonders ontdekt!").
next(lievelingseten, s2, "true", s3).

move(lievelingseten, s3, say).
text(lievelingseten, s3, "Heel veel, eten, dat heel veel kinderen heel lekker vinden").
next(lievelingseten, s3, "true", s4).

move(lievelingseten, s4, say).
text(lievelingseten, s4, "begint met een P!").
next(lievelingseten, s4, "true", s5).

move(lievelingseten, s5, say).
text(lievelingseten, s5, "Zoals: pizza, pasta, pannenkoeken, poffertjes, en patat.").
next(lievelingseten, s5, "true", s6).

move(lievelingseten, s6, question).
moveConfig(lievelingseten, s6, [type=input, context="lievelingseten_met_p", options=['pizza', 'pasta', 'pannenkoeken', 'poffertjes', 'patat'], fast=yes, umVariable=lievelingseten_met_p]).
text(lievelingseten, s6, "Welke P vind jij de allerlekkerste P?").
next(lievelingseten, s6, "pizza", s7pizza1).
next(lievelingseten, s6, "pasta", s7pasta1).
next(lievelingseten, s6, "pannenkoeken", s7pannenkoeken1).
next(lievelingseten, s6, "poffertjes", s7poffertjes1).
next(lievelingseten, s6, "patat", s7patat1).
next(lievelingseten, s6, "fail", s7fail_lievelingseten_met_p1).
next(lievelingseten, s6, "_others", s7fail_lievelingseten_met_p1).

move(lievelingseten, s7pizza1, say).
text(lievelingseten, s7pizza1, "Pizza! Pizza! Ooooh pizza!").
next(lievelingseten, s7pizza1, "true", s7pizza2).

move(lievelingseten, s7pizza2, question).
moveConfig(lievelingseten, s7pizza2, [type=yesno, context='answer_yesno', umVariable=pizza_sliert]).
text(lievelingseten, s7pizza2, "Heb je ook wel eens dat de kaas zo erg gesmolten is, dat er een hele sliert tussen je mond en je pizzapunt hangt als je een hap neemt?").
next(lievelingseten, s7pizza2, "answer_yes", s7wel_pizza_sliert1).
next(lievelingseten, s7pizza2, "answer_dontknow", s7wel_pizza_sliert1).
next(lievelingseten, s7pizza2, "fail", s7wel_pizza_sliert1).
next(lievelingseten, s7pizza2, "answer_no", s7wel_pizza_sliert1).

move(lievelingseten, s7wel_pizza_sliert1, say).
text(lievelingseten, s7wel_pizza_sliert1, "Sommige mensen vinden dat er vies uit zien, maar ik niet!").
next(lievelingseten, s7wel_pizza_sliert1, "true", s7wel_pizza_sliert2).

move(lievelingseten, s7wel_pizza_sliert2, say).
text(lievelingseten, s7wel_pizza_sliert2, "Zo'n sliert lijkt op het allerbeste snoer waar ik stroom door krijg.").
next(lievelingseten, s7wel_pizza_sliert2, "true", s7wel_pizza_sliert3).

move(lievelingseten, s7wel_pizza_sliert3, say).
text(lievelingseten, s7wel_pizza_sliert3, "En mamma mia!").
next(lievelingseten, s7wel_pizza_sliert3, "true", s7wel_pizza_sliert4).

move(lievelingseten, s7wel_pizza_sliert4, say).
text(lievelingseten, s7wel_pizza_sliert4, "Als zo'n sliert voor jou proeft zoals stroom voor mij.").
next(lievelingseten, s7wel_pizza_sliert4, "true", s7wel_pizza_sliert5).

move(lievelingseten, s7wel_pizza_sliert5, say).
text(lievelingseten, s7wel_pizza_sliert5, "dan kan zo'n sliert alleen maar bewijs voor een superpizza zijn!").
next(lievelingseten, s7wel_pizza_sliert5, "true", s8).

move(lievelingseten, s7pasta1, say).
text(lievelingseten, s7pasta1, "Fantastico!").
next(lievelingseten, s7pasta1, "true", s7pasta2).

move(lievelingseten, s7pasta2, say).
text(lievelingseten, s7pasta2, "Dat is Italiaans voor geweldig!").
next(lievelingseten, s7pasta2, "true", s7pasta3).

move(lievelingseten, s7pasta3, say).
text(lievelingseten, s7pasta3, "Dat heb ik geleerd van Italiaanse robots die pasta maken.").
next(lievelingseten, s7pasta3, "true", s7pasta4).

move(lievelingseten, s7pasta4, say).
text(lievelingseten, s7pasta4, "Robots kunnen natuurlijk geen pasta eten,").
next(lievelingseten, s7pasta4, "true", s7pasta5).

move(lievelingseten, s7pasta5, say).
text(lievelingseten, s7pasta5, "maar al die verschillende vormpjes vinden wij te gek!").
next(lievelingseten, s7pasta5, "true", s8).

move(lievelingseten, s7pannenkoeken1, say).
text(lievelingseten, s7pannenkoeken1, "Pannenkoeken lijken mij ook heel lekker!").
next(lievelingseten, s7pannenkoeken1, "true", s7pannenkoeken2).

move(lievelingseten, s7pannenkoeken2, say).
text(lievelingseten, s7pannenkoeken2, "Ik heb gezien dat jullie daar stroop op doen.").
next(lievelingseten, s7pannenkoeken2, "true", s7pannenkoeken3).

move(lievelingseten, s7pannenkoeken3, say).
text(lievelingseten, s7pannenkoeken3, "Dat lijkt wel een beetje op motorolie!").
next(lievelingseten, s7pannenkoeken3, "true", s7pannenkoeken4).

move(lievelingseten, s7pannenkoeken4, say).
text(lievelingseten, s7pannenkoeken4, "In de toekomst komen er vast pannenkoekenhuizen voor mensen en robots samen.").
next(lievelingseten, s7pannenkoeken4, "true", s7pannenkoeken5).

move(lievelingseten, s7pannenkoeken5, say).
text(lievelingseten, s7pannenkoeken5, "Daar hebben ze dan pannenkoeken met stroop voor jou").
next(lievelingseten, s7pannenkoeken5, "true", s7pannenkoeken6).

move(lievelingseten, s7pannenkoeken6, say).
text(lievelingseten, s7pannenkoeken6, "en harde schijven met motorolie voor mij!").
next(lievelingseten, s7pannenkoeken6, "true", s8).

move(lievelingseten, s7poffertjes1, say).
text(lievelingseten, s7poffertjes1, "Poffertjes vind ik er ook lekker uit zien!").
next(lievelingseten, s7poffertjes1, "true", s7poffertjes2).

move(lievelingseten, s7poffertjes2, say).
text(lievelingseten, s7poffertjes2, "En het woord klinkt ook heel lekker.").
next(lievelingseten, s7poffertjes2, "true", s7poffertjes3).

move(lievelingseten, s7poffertjes3, say).
text(lievelingseten, s7poffertjes3, "Pof pof poffertje!").
next(lievelingseten, s7poffertjes3, "true", s7poffertjes4).

move(lievelingseten, s7poffertjes4, say).
text(lievelingseten, s7poffertjes4, "En het rijmt op wat jij bent als je heel veel poffertjes krijgt").
next(lievelingseten, s7poffertjes4, "true", s7poffertjes5).

move(lievelingseten, s7poffertjes5, say).
text(lievelingseten, s7poffertjes5, "dan ben je een echt boffertje!").
next(lievelingseten, s7poffertjes5, "true", s8).

move(lievelingseten, s7patat1, say).
text(lievelingseten, s7patat1, "Als ik een mens was, zou ik dat ook de lekkerste P vinden!").
next(lievelingseten, s7patat1, "true", s7patat2).

move(lievelingseten, s7patat2, say).
text(lievelingseten, s7patat2, "Ik vind vooral de frituurpan leuk.").
next(lievelingseten, s7patat2, "true", s7patat3).

move(lievelingseten, s7patat3, say).
text(lievelingseten, s7patat3, "Die lijkt op het badje met olie waar ik soms even in wordt gelegd.").
next(lievelingseten, s7patat3, "true", s7patat4).

move(lievelingseten, s7patat4, say).
text(lievelingseten, s7patat4, "Dat helpt als ik een beetje vastgeroest ben.").
next(lievelingseten, s7patat4, "true", s7patat5).

move(lievelingseten, s7patat5, say).
text(lievelingseten, s7patat5, "Misschien mag ik de volgende keer wel in de frituurpan zwemmen!").
next(lievelingseten, s7patat5, "true", s7patat6).

move(lievelingseten, s7patat6, say).
text(lievelingseten, s7patat6, "Maar die moet dan wel uitstaan natuurlijk.").
next(lievelingseten, s7patat6, "true", s7patat7).

move(lievelingseten, s7patat7, say).
text(lievelingseten, s7patat7, "anders kom ik eruit als een Hero-kroket!").
next(lievelingseten, s7patat7, "true", s8).

move(lievelingseten, s8, question).
moveConfig(lievelingseten, s8, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(lievelingseten, s8, "Wat vind jij eigenlijk lekker aan %lievelingseten_met_p%?").
next(lievelingseten, s8, "success", s9).
next(lievelingseten, s8, "fail", s9).

move(lievelingseten, s9, say).
text(lievelingseten, s9, "Zo dat klinkt goed.").
next(lievelingseten, s9, "true", s10).

move(lievelingseten, s10, say).
text(lievelingseten, s10, "Ik hoop dat er snel een robot variant komt van %lievelingseten_met_p%.").
