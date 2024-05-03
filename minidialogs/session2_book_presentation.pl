%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 2: co-reading	from the beginning of the book       %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Once the selected book is presented and handed, the robot invites the child to read a section aloud.
minidialog(book_presentation, [type=placeholder, function=presentation]).
move(book_presentation, s1, say).
text(book_presentation,  s1, "Ik heb dus hard gezocht afgelopen week om speciaal voor jou een boek te kieze.").
next(book_presentation,  s1, "true",  s2).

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

% dat je zei dat je houdt van %interest_hobbies% , 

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
text(book_presentation,  s14, "Het boek is geworden:").
next(book_presentation,  s14, "true",  s14sound).

move(book_presentation, s14sound, say).
audio(book_presentation, s14sound, file, "resources/sounds/drum_roll.wav").
next(book_presentation,  s14sound, "true",  s15).

move(book_presentation, s15, say).
text(book_presentation,  s15, "%assigned_book%").
next(book_presentation,  s15, "true",  s16).

move(book_presentation, s16, say).
placeholder_text(book_presentation, s16, why_assigned). % Templated variable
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