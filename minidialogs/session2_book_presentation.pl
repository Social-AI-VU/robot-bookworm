%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	        Session 2: Presenting the Book	           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Reveal and motivation			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(book_presentation, [type=placeholder]).
move(book_presentation, s1, question).
moveConfig(book_presentation, s1, [type=yesno, context='answer_yesno', inputModality=[speech=1]]).
text(book_presentation, s1, "Heb jij toevallig een tekening gemaakt over ons zelfbedachte verhaal over %preferred_book_subject% deze week?").
next(book_presentation, s1, 'answer_yes', s0yes).
next(book_presentation, s1, 'answer_no', s0no).
next(book_presentation, s1, 'answer_dontknow', s0no).
next(book_presentation, s1, 'fail', s0no).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(book_presentation, s0yes, say).
text(book_presentation, s0yes, "Ohh ik ben erg benieuwd zeg. Vertel, waar gaat de tekening over?").
next(book_presentation, s0yes, "true", s0toe).

move(book_presentation, s0toe, question).
moveConfig(book_presentation, s0toe, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(book_presentation, s0toe, "Wacht eventjes en druk op mijn teen als je klaar bent met vertellen.").
leds(book_presentation, s0toe, reset).
next(book_presentation, s0toe, "success", s0leds). 
next(book_presentation, s0toe, "fail", s0leds).

move(book_presentation, s0leds, say).
leds(book_presentation, s0leds, direct, ["RightFootLeds"], ["green"]).
moveConfig(book_presentation, s0leds, [eventListener=['true'='RightBumperPressed']]).
next(book_presentation, s0leds, "true", s0a).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(book_presentation, s0no, say).
text(book_presentation,  s0no, "Ohh dat geeft niks. Soms heb je gewoon even geen inspiratie.").
next(book_presentation,  s0no, "true",  s0notekening).

move(book_presentation, s0a, say).
text(book_presentation,  s0a, "Fascinerend zeg!! Als je wilt mag je hem hier bij mij achterlaten. Dan hang ik hem aan de muur bij mijn leesplekje voor wat inspiratie.").
next(book_presentation,  s0a, "true",  s1final).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(book_presentation, s1final, say).
text(book_presentation,  s1final, "Ik had vorige week ook beloofd iets voor jou mee te nemen.").
next(book_presentation,  s1final, "true",  s1real).

move(book_presentation, s1real, say).
text(book_presentation,  s1real, "Ik heb dus hard gezocht afgelopen week om speciaal voor jou een boek te kieze.").
next(book_presentation,  s1real, "true",  s2).

move(book_presentation, s2, say).
text(book_presentation,  s2, "Ik heb mijn boekenkast flink doorgespit, en gekeken wat er allemaal stond, en welk boek daarvan goed bij jou zou kunnen passen.").
next(book_presentation,  s2, "true",  s3).

move(book_presentation, s3, say).
text(book_presentation,  s3, "Nou ik denk dat ik er wel eentje gevonden heb hoor.").
next(book_presentation,  s3, "true",  s4).

move(book_presentation, s4, say).
text(book_presentation,  s4, "Ik heb het boek zelf bekeken, doorgebladerd en bedacht: wat zou %first_name% er van vinden?").
next(book_presentation,  s4, "true",  s5).

move(book_presentation, s5, say).
text(book_presentation,  s5, "Ik dacht dan aan wat je vorige keer tijdens ons gesprekje hebt verteld.").
next(book_presentation,  s5, "true",  s6).

move(book_presentation, s6, continuator).
next(book_presentation, s6, [[umVariable=interest_plays_sport, filter=green, values=["answer_yes"]], [umVariable=interest_sports_value, filter=green, values=["_any"]]], s6playssports).
next(book_presentation, s6, [[umVariable=interest_intersted_in_sports, filter=green, values=["answer_yes"]], [umVariable=interest_sports_value, filter=green, values=["_any"]]], s6likessports).
next(book_presentation, s6, [[umVariable=interest_intersted_in_sports, filter=red, values=["answer_yes"]]], s6dislikessports).
next(book_presentation, s6, "true", s7).

move(book_presentation, s6playssports, say).
text(book_presentation,  s6playssports, "Ik weet nog goed dat je aan %interest_sports_value% doet").
next(book_presentation,  s6playssports, "true",  s6bridge).

move(book_presentation, s6likessports, say).
text(book_presentation,  s6likessports, "Ik weet nog goed dat je geen sport doet, maar wel %interest_sports_value% leuk vind.").
next(book_presentation,  s6likessports, "true",  s6bridge).

move(book_presentation, s6dislikessports, say).
text(book_presentation,  s6dislikessports, "Ik weet nog goed dat je niet zo van sport houd.").
next(book_presentation,  s6dislikessports, "true",  s6bridge).

move(book_presentation, s6bridge, say).
text(book_presentation,  s6bridge, "En").
next(book_presentation,  s6bridge, "true",  s7).

move(book_presentation, s7, continuator).
next(book_presentation, s7, [[umVariable=interest_animal_has_pet, filter=green, values=["answer_yes"]], [umVariable=interest_animal_pet_value, filter=green, values=["_any"]]], s7haspets).
next(book_presentation, s7, [[umVariable=interest_animal_has_pet, filter=green, values=["answer_yes"]], [umVariable=interest_animal_pet_amount, filter=red, values=["0", "1"]]], s7hasmultiplepets).
next(book_presentation, s7, [[umVariable=interest_animal_likes, filter=green, values=["answer_yes"]], [umVariable=interest_animal_favorite, filter=green, values=["_any"]]], s7likesanimals).
next(book_presentation, s7, [[umVariable=interest_animal_likes, filter=red, values=["answer_yes"]]], s7dislikesanimals).
next(book_presentation, s7, "true", s7).

move(book_presentation, s7haspets, say).
text(book_presentation,  s7haspets, "Je hebt een %interest_animal_pet_value% als huisdier.").
next(book_presentation,  s7haspets, "true",  s8).

move(book_presentation, s7hasmultiplepets, say).
text(book_presentation,  s7hasmultiplepets, "Je hebt meerdere huisdieren.").
next(book_presentation,  s7hasmultiplepets, "true",  s8).

move(book_presentation, s7likesanimals, say).
text(book_presentation,  s7likesanimals, "Je vind een %interest_animal_favorite% een cool dier.").
next(book_presentation,  s7likesanimals, "true",  s8).

move(book_presentation, s7dislikesanimals, say).
text(book_presentation,  s7dislikesanimals, "Je houd niet zo van dieren.").
next(book_presentation,  s7dislikesanimals, "true",  s8).

move(book_presentation, s8, say).
text(book_presentation,  s8, "Over boeken gesproken.").
next(book_presentation,  s8, "true",  s9).

move(book_presentation, s9, continuator).
next(book_presentation, s9, [[umVariable=preferred_book_type, filter=red, values=["maakt niet uit"]]], s9book_type_preference).
next(book_presentation, s9, "true", s10).

move(book_presentation, s9book_type_preference, say).
text(book_presentation,  s9book_type_preference, "Ik weet dat je liever een boek met %preferred_book_type% leest.").
next(book_presentation,  s9book_type_preference, "true",  s7).

move(book_presentation, s10, say).
text(book_presentation,  s10, "Je hebt een cool verhaal bedacht over %preferred_book_subject% en %preferred_book_place%.").
next(book_presentation,  s10, "true",  s11).

move(book_presentation, s11, say).
text(book_presentation,  s11, "Daarnaast weet ik nog wat je lievelingsboek was.").
next(book_presentation,  s11, "true",  s12).

move(book_presentation, s12, say).
text(book_presentation,  s12, "Dat heb ik allemaal meegenomen in mijn zoektocht.").
next(book_presentation,  s12, "true",  s13).

move(book_presentation, s13, say).
text(book_presentation,  s13, "Ik dacht bij het boek dat ik vond: dit is top! dit kan zo maar eens echt goed bij %first_name% passen").
next(book_presentation,  s13, "true",  s14).

move(book_presentation, s14, say).
text(book_presentation,  s14, "Bij het tromgeroffel mag je de doek van het boek afhalen. Het boek is geworden:").
next(book_presentation,  s14, "true",  s14sound).

move(book_presentation, s14sound, say).
audio(book_presentation, s14sound, file, "resources/sounds/drum_roll.wav").
next(book_presentation,  s14sound, "true",  s15).

move(book_presentation, s15, say).
text(book_presentation,  s15, "%assigned_book%").
next(book_presentation,  s15, "true",  s16).

move(book_presentation, s16, say).
placeholder_text(book_presentation, s16, llm_why_assigned). % Templated variable
next(book_presentation,  s16, "true",  s17).

move(book_presentation, s17, say).
text(book_presentation,  s17, "Natuurlijk kan niet alles in 1 boek zitten. Toch denk ik dat het echt wat voor je is.").
next(book_presentation,  s17, "true",  s18).

move(book_presentation, s18, question).
moveConfig(book_presentation, s18, [type=yesno, context='answer_yesno', umVariable=assigned_book_already_known]).
text(book_presentation,  s18, "Ken jij dit boek al?").
next(book_presentation, s18, "answer_yes", s19yes).
next(book_presentation, s18, "answer_no", s19no).
next(book_presentation, s18, "answer_dontknow", s20no).
next(book_presentation, s18, "fail", s20no).

move(book_presentation, s19no, say).
text(book_presentation,  s19no, "Oh kijk eens aan! Leuk! Dan heb je iets nieuws om te lezen!").
next(book_presentation,  s19no, "true",  s20no).

move(book_presentation, s20no, say).
text(book_presentation,  s20no, "Ik ben erg benieuwd of je het leuk vindt!").

move(book_presentation, s19yes, say).
text(book_presentation,  s19yes, "Oh kijk eens aan! Leuk!").
next(book_presentation,  s19yes, "true",  s20yes).

move(book_presentation, s20yes, question).
moveConfig(book_presentation, s20yes, [type=yesno, context='answer_yesno', umVariable=assigned_book_already_read]).
text(book_presentation,  s20yes, "Heb jij het boek toevallig al een keer gelezen?").
next(book_presentation, s20yes, "answer_yes", s21readyes).
next(book_presentation, s20yes, "answer_no", s21readno).
next(book_presentation, s20yes, "answer_dontknow", s22readno).
next(book_presentation, s20yes, "fail", s22readno).

move(book_presentation, s21readyes, say).
text(book_presentation,  s21readyes, "Wat goed zeg! Weet je, het kan dus hartstikke leuk zijn om een boek nog een keer te leezen: je ontdenkt dan vaak allemaal nieuwe dingen in het boek.").
next(book_presentation, s21readyes, "true", s22readyes).

move(book_presentation, s22readyes, say).
text(book_presentation,  s22readyes, "Of bijvoorbeeld omdat het al een tijdje geleden is kan het een beetje voelen als thuiskomen bij een oude vriend. Ik ben erg benieuwd naar hoe jij het vindt om het nog een keer te leezun!").

move(book_presentation, s21readno, say).
text(book_presentation,  s21readno, "Dat komt goed uit!").
next(book_presentation, s21readno, "true", s22readno).

move(book_presentation, s22readno, say).
text(book_presentation,  s22readno, "Ik ben erg benieuwd of je het leuk vindt!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Co-reading			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Once the selected book is presented and handed, the robot invites the child to read a section aloud.
minidialog(co_reading, [type=book, function=coreading]).
move(co_reading, s1, say).
text(co_reading, s1, "Zeg %first_name%, laten we een beginnetje maken aan het boek.").
next(co_reading, s1, "true",  s2).

move(co_reading, s2, say).
text(co_reading, s2, "Ik heb het doorgebladerd, maar zelf nog niet helemaal gelezen.").
next(co_reading, s2, "true",  s3).

move(co_reading, s3, say).
text(co_reading, s3, "Ik ben zo benieuwd!").
next(co_reading, s3, "true",  s4).

move(co_reading, s4, question).
moveConfig(co_reading, s4, [type=yesno, context='answer_yesno']).
text(co_reading, s4, "Zou je een stukje aan mij willen voorlezen?").
next(co_reading, s4, "answer_yes", s5ja).
next(co_reading, s4, "answer_no", s5nee).
next(co_reading, s4, "answer_dontknow", s5nee).
next(co_reading, s4, "fail", s5ja).

move(co_reading, s5ja, say).
text(co_reading,  s5ja, "Super!").
next(co_reading,  s5ja, "true",  s6ja).

move(co_reading, s6ja, say).
text(co_reading,  s6ja, "Zoek het begin van het eerste hoofdstuk, en lees de eerste alinea of twee.").
next(co_reading,  s6ja, "true",  s7ja).

move(co_reading, s7ja, say).
text(co_reading,  s7ja, "Dan luister ik aandachtig.").
next(co_reading,  s7ja, "true",  s8ja).

move(co_reading, s8ja, say).
text(co_reading,  s8ja, "En als je klaar bent kun je op mijn teen drukken onder het groene lampje.").
moveConfig(co_reading, s8ja, [eventListener=['true'='RightBumperPressed']]).
leds(co_reading, s8ja, direct, ["RightFootLeds"], ["green"]).
next(co_reading,  s8ja, "true",  s9ja).

move(co_reading, s9ja, say).
text(co_reading,  s9ja, "Heel erg bedankt. Wat heb je dat goed voorgelezen! Bizar.").
leds(co_reading, s9ja, reset).

move(co_reading, s5nee, say).
text(co_reading,  s5nee, "Helemaal oke. Het zou jou wel helpen met lezen, als je nu een begin maakt.").
next(co_reading,  s5nee, "true",  s6nee).

move(co_reading, s6nee, say).
text(co_reading,  s6nee, "Weet je wat. Lees maar een stukje in je hoofd.").
next(co_reading,  s6nee, "true",  s7nee).

move(co_reading, s7nee, say).
text(co_reading,  s7nee, "Gewoon, 1 of 2 alinea van het eerste hoofdstuk.").
next(co_reading,  s7nee, "true",  s8nee).

move(co_reading, s8nee, say).
text(co_reading,  s8nee, "En als je klaar bent kun je op mijn teen drukken onder het groene lampje.").
moveConfig(co_reading, s8nee, [eventListener=['true'='RightBumperPressed']]).
leds(co_reading, s8nee, direct, ["RightFootLeds"], ["green"]).
next(co_reading,  s8nee, "true",  s9nee).

move(co_reading, s9nee, say).
text(co_reading,  s9nee, "Zo even tot hier.").
leds(co_reading, s9nee, reset).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	First connections		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(first_connections, [type=book, function=connections]).

move(first_connections, s1, say).
text(first_connections, s1, "Laten we even terugdenken aan wat je net hebt gelezen.").
next(first_connections, s1, "true", s2).

move(first_connections, s2, say).
text(first_connections, s2, "Ik ben heel benieuwd naar jouw ideeën!").
next(first_connections, s2, "true", s3).

move(first_connections, s3, question).
moveConfig(first_connections, s3, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_expectations]).
text(first_connections, s3, "Wat denk je dat er hierna gaat gebeuren in het verhaal? ").
next(first_connections, s3, "success", s4).
next(first_connections, s3, "fail", s4f).

move(first_connections, s4, say).
text(first_connections, s4, "Bizar! Dan mag je me volgende keer vertellen of je gelijk hebt.").
next(first_connections, s4, "true", s5).

move(first_connections, s4f, say).
text(first_connections, s4f, "Bizar!").
next(first_connections, s4f, "true", s5).

move(first_connections, s5, question).
moveConfig(first_connections, s5, [type=yesno, context='answer_yesno', inputModality=[speech=1], umVariable=reading_found_first_connection]).
text(first_connections, s5, "In dit stuk, was er iets dat te maken heeft met jou, jouw hobbies, of iets dat je leuk vind?").
next(first_connections, s5, 'answer_yes', s6yes).
next(first_connections, s5, 'answer_no', s6no).
next(first_connections, s5, 'answer_dontknow', s6no).
next(first_connections, s5, 'fail', s6no).

move(first_connections, s6yes, say).
text(first_connections, s6yes, "Dat is leuk om te horen! Het is gaaf als je iets in een boek vindt dat echt bij jou past.").
next(first_connections, s6yes, "success", s7yes).
next(first_connections, s6yes, "fail", s7yes).

move(first_connections, s7yes, question).
moveConfig(first_connections, s7yes, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_first_connections]).
text(first_connections, s7yes, "Wat uit het boek past goed bij je?").
next(first_connections, s7yes, "success", s8yes).
next(first_connections, s7yes, "fail", s8yes).

move(first_connections, s8yes, say).
text(first_connections, s8yes, "Dat is interessant! Fijn dat je dingen hebt ontdekt uit het boek die bij je passen.").
next(first_connections, s8yes, "true", s9).

move(first_connections, s6no, say).
text(first_connections, s6no, "Dat is ook prima.").
next(first_connections, s6no, "true", s7no).

move(first_connections, s7no, say).
text(first_connections, s7no, "Soms moeten we dieper graven of meer lezen om dingen in het boek te vinden je bij je passen.").
next(first_connections, s7no, "true", s9).

move(first_connections, s9, say).
text(first_connections, s9, "Ik zal komende week ook opzoek gaan in het boek naar dingen die ik vind passen bij jou.").
next(first_connections, s9, "true", s10).

move(first_connections, s10, say).
text(first_connections, s10, "Weetje wat, laten we dat samen doen.").
next(first_connections, s10, "true", s11).

move(first_connections, s11, say).
text(first_connections, s11, "Probeer tijdens het lezen thuis of op school te letten op dingen die je interessant vindt, of die te maken hebben met je hobby's.").


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Book Hook			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(book_hook, [type=placeholder]).

move(book_hook, s1, say).
text(book_hook,  s1, "Zo we zijn bijna bij het einde gekomen.").
next(book_hook,  s1, "true",  s2).

move(book_hook, s2, say).
text(book_hook,  s2, "Ik had me nog iets bedacht over jou en het boek.").
next(book_hook,  s2, "true",  s3).

move(book_hook, s3, say).
placeholder_text(book_hook, s3, llm_book_hook).
next(book_hook, s3, "true", s4).

move(book_hook, s4, say).
text(book_hook,  s4, "bizar!").
next(book_hook,  s4, "true",  s5).

move(book_hook, s5, say).
text(book_hook,  s5, "In dit boek zul je hopelijk nog meer dingen tegenkomen die bij je passen.").
next(book_hook,  s5, "true",  s6).

move(book_hook, s6, say).
text(book_hook,  s6, "Volgende keer hoor ik graag wat jij allemaal vind passen bij jou").
next(book_hook,  s6, "true",  s7).

move(book_hook, s7, say).
text(book_hook,  s7, "Ik kan niet wachten om te horen wat je van het boek vindt!").
next(book_hook,  s7, "true",  s8).

move(book_hook, s8, say).
text(book_hook,  s8, " De volgende keer gaan we samen kletsen over het boek.").
