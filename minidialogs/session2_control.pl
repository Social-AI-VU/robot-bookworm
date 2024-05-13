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
text(book_presentation_control,  s2, "Het boek is %assigned_book%").
next(book_presentation_control,  s2, "true",  s3).

move(book_presentation_control, s3, say).
text(book_presentation_control,  s3, "Ik hoop dat je het leuk vindt!").
next(book_presentation_control,  s3, "true",  s4).

move(book_presentation_control, s4, question).
moveConfig(book_presentation_control, s4, [type=yesno, context='answer_yesno', inputModality=[speech=1]]).
text(book_presentation_control, s4, "Heb jij toevallig een tekening over een bizarre droom gemaakt deze week?").
next(book_presentation_control, s4, 'answer_yes', s4yes).
next(book_presentation_control, s4, 'answer_no', s4no).
next(book_presentation_control, s4, 'answer_dontknow', s4no).
next(book_presentation_controle, s4, 'fail', s4no).

move(book_presentation_control, s4yes, say).
text(book_presentation_control,  s4yes, "Cool! Vertel eens, waar gaat de tekening over?").
next(book_presentation_control,  s4yes, "true",  s4yesleds).

move(book_presentation_control, s4yesleds, question).
moveConfig(book_presentation_control, s4yesleds, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(book_presentation_control, s4yesleds, "Wacht eventjes en druk op mijn teen als je klaar bent met vertellen.").
leds(book_presentation_control, s4yesleds, reset).
next(book_presentation_control, s4yesleds, "success", s0leds). 
next(book_presentation_control, s4yesleds, "fail", s0leds).

move(book_presentation_control, s0leds, say).
leds(book_presentation_control, s0leds, direct, ["RightFootLeds"], ["green"]).
moveConfig(book_presentation_control, s0leds, [eventListener=['true'='RightBumperPressed']]).
next(book_presentation_control, s0leds, "true", s5).

move(book_presentation_control, s4no, say).
text(book_presentation_control,  s4no, "Oh dat geeft niks. Soms heb je gewoon geen inspiratie of weet je even niks bizars.").
next(book_presentation_control,  s4no, "true",  s5).

move(book_presentation_control, s5, say).
text(book_presentation_control,  s5, "Wat een bizarre droom zeg!!").
next(book_presentation_control,  s5, "true",  s6).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Presentation			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(implementation_intention_control_control, [type=book, function=presentation]).
move(implementation_intention_control, s1, say).
text(implementation_intention_control,  s1, "Ik zal je een geheimpje vertellen.").
next(implementation_intention_control,  s1, "true",  s2).

move(implementation_intention_control, s2, say).
text(implementation_intention_control,  s2, "Ik heb een speciale truc waarmee jij makkelijker kan lezen!").
next(implementation_intention_control,  s2, "true",  s3).

move(implementation_intention_control, s3, question).
moveConfig(implementation_intention_control, s3, [type=yesno, context='answer_yesno']).
text(implementation_intention_control,  s3, "Heb jij wel eens dat je van plan bent om te lezen, maar dat je het toch niet doet?").
next(implementation_intention_control, s3, 'answer_yes', s4y).
next(implementation_intention_control, s3, 'answer_no', s4n).
next(implementation_intention_control, s3, 'answer_dontknow', s4d).
next(implementation_intention_control, s3, 'fail', s4f).

move(implementation_intention_control, s4y, say).
text(implementation_intention_control,  s4y, "Het is ook lastig om je aan zoiets te houden.").
next(implementation_intention_control, s4y, 'true', s5y).

move(implementation_intention_control, s5y, say).
text(implementation_intention_control,  s5y, "Soms vergeet je het, kom je er niet aan toe, of heb je op dat moment geen zin.").
next(implementation_intention_control, s5y, 'true', s6y).

move(implementation_intention_control, s6y, say).
text(implementation_intention_control,  s6y, "Gelukkig helpt mijn speciale truc hier goed bij!").
next(implementation_intention_control, s6y, 'true', s8).

move(implementation_intention_control, s4n, say).
text(implementation_intention_control,  s4n, "Wat fijn om te horen!").
next(implementation_intention_control, s4n, 'true', s5n).

move(implementation_intention_control, s5n, say).
text(implementation_intention_control,  s5n, "Ook bij mensen die zich goed aan hun eigen plannen kunnen houden helpt mijn truc.").
next(implementation_intention_control, s5n, 'true', s6n).

move(implementation_intention_control, s6n, say).
text(implementation_intention_control,  s6n, "Zo hoef je minder na te denken over wanneer je wilt lezen.").
next(implementation_intention_control, s6n, 'true', s7n).

move(implementation_intention_control, s7n, say).
text(implementation_intention_control,  s7n, "Dan gaat het meer van zelf.").
next(implementation_intention_control, s7n, 'true', s8).

move(implementation_intention_control, s4d, say).
text(implementation_intention_control,  s4d, "Nee, snap ik!").
next(implementation_intention_control, s4d, 'true', s5d).

move(implementation_intention_control, s5df, say).
text(implementation_intention_control,  s5df, "Mijn truc werkt bij mensen die hier moeite mee hebben.").
next(implementation_intention_control, s5df, 'true', s6d).

move(implementation_intention_control, s6df, say).
text(implementation_intention_control,  s6df, "Maar het helpt ook mensen die er juist geen moeite mee hebben.").
next(implementation_intention_control, s6df, 'true', s8).

move(implementation_intention_control, s4f, say).
text(implementation_intention_control,  s4f, "Oh, oké.").
next(implementation_intention_control, s4f, 'true', s5df).

move(implementation_intention_control, s8, say).
text(implementation_intention_control,  s8, "De truc heet: Het Leeskompas.").
next(implementation_intention_control, s8, 'true', s9).

move(implementation_intention_control, s9, say).
text(implementation_intention_control,  s9, "Het heet zo omdat je er je leesplannen mee kan navigeren.").
next(implementation_intention_control, s9, 'true', s10).

move(implementation_intention_control, s10, say).
text(implementation_intention_control,  s10, "Het Leeskompas begint met een als-gedeelte.").
next(implementation_intention_control, s10, 'true', s11).

move(implementation_intention_control, s11, say).
text(implementation_intention_control,  s11, "Dit geeft antwoord op de vraag: Wanneer wil ik mijn boek lezen?").
next(implementation_intention_control, s11, 'true', s12).

move(implementation_intention_control, s12, say).
text(implementation_intention_control,  s12, "De truc werkt het beste als de situatie die je kiest vaak voorkomt en bij jou past.").
next(implementation_intention_control, s12, 'true', s13).

move(implementation_intention_control, s13, say).
text(implementation_intention_control,  s13, "Ook is het beter als het van buitenaf komt.").
next(implementation_intention_control, s13, 'true', s14).

move(implementation_intention_control, s14, say).
text(implementation_intention_control,  s14, "Stel bijvoorbeeld dat ik een Leeskompas wil maken voor mezelf.").
next(implementation_intention_control, s14, 'true', s15).

move(implementation_intention_control, s15, say).
text(implementation_intention_control,  s15, "Dan zou ik beter niet als ik me verveel kunnen kiezen, omdat dat een gevoel is van binnenuit.").
next(implementation_intention_control, s15, 'true', s16).

move(implementation_intention_control, s16, say).
text(implementation_intention_control,  s16, "Maar bijvoorbeeld als ik aan mijn oplader lig, want dat is wat concreter.").
next(implementation_intention_control, s16, 'true', s17).

move(implementation_intention_control, s17, say).
text(implementation_intention_control,  s17, "Het tweede gedeelte van het Leeskompas is het dan-gedeelte.").
leds(implementation_intention_control, s17, reset).
next(implementation_intention_control, s17, 'true', s18).

move(implementation_intention_control, s18, say).
text(implementation_intention_control,  s18, "Hierin beschrijf je precies hoe je je boek gaat lezen op het dan-moment.").
next(implementation_intention_control, s18, 'true', s19).

move(implementation_intention_control, s19, say).
text(implementation_intention_control,  s19, "Je zou bijvoorbeeld een hoofdstuk of een paar pagina's uit je boek kunnen lezen.").
next(implementation_intention_control, s19, 'true', s20).

move(implementation_intention_control, s20, say).
text(implementation_intention_control,  s20, "De als en dan zinnen kun je op een boekenlegger schrijven om ze goed te kunnen onthouden.").
next(implementation_intention_control, s20, 'true', s21).

move(implementation_intention_control, s21, question).
moveConfig(implementation_intention_control, s21, [type=input, context="boekenlegger_keuze", options=['linker', 'middelste', 'rechter'], fast=yes, umVariable=boekenlegger]).
text(implementation_intention_control, s21, "Welke vind je het mooist? De linker, middelste of de rechter?").
next(implementation_intention_control, s21, "success", s22).
next(implementation_intention_control, s21, "fail", s22).

move(implementation_intention_control, s22, say).
text(implementation_intention_control,  s22, "Die is mooi hè. Stop hem maar vast in je boek. Vergeet thuis niet de als en dan zinnen er op te schrijven.").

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
text(autonome_droom, s20, "en deden kunstjes, oefeningen en trucs.").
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


