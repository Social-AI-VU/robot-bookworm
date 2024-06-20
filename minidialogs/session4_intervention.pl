%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	     Session 4: Intervention minidialogs           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	 Discussion - Connections Summary	   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(connections_summary, [type=placeholder]).
move(connections_summary, s1, say).
text(connections_summary, s1, "Laten we even kletsen over het boek.").
next(connections_summary, s1, "true", s2).

move(connections_summary, s2, question).
moveConfig(connections_summary, s2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_identified_connections_4]).
text(connections_summary, s2, "Wat zijn dingen uit het boek die goed bij jou passen? Als je klaar ben met vertellen, druk maar weer op mijn teentje.").
next(connections_summary, s2, "success", s3ready).
next(connections_summary, s2, "fail", s4).

move(connections_summary, s3ready, say).
leds(connections_summary, s3ready, direct, ["RightFootLeds"], ["green"]).
moveConfig(connections_summary, s3ready, [eventListener=['true'='RightBumperPressed']]).
next(connections_summary, s3ready, "true", s3).

move(connections_summary, s3, continuator).
leds(connections_summary, s3, reset).
next(connections_summary, s3, [[umVariable=child_identified_connections_4 , filter=green, values=["weet ik niet", "ik weet het niet", "ik weet niet", "weet ik het niet", "geen idee", "weet ik echt niet", "dat weet ik niet", "ik ben niet zeker", "ik ben er niet zeker van", "weet ik niet zeker", "geen flauw idee", "ik heb geen idee", "geen idee",  "geen benul", "weet het niet precies", "ik weet het echt niet"]]], s3nietpas).
next(connections_summary, s3, "true", s3pas).

move(connections_summary, s3pas, say).
text(connections_summary, s3pas, "Dat is interessant! Het is altijd bijzonder om te zien hoe een verhaal kan aansluiten bij onze eigen interesses.").
next(connections_summary, s3pas, "true", s4).

move(connections_summary, s3nietpas, say).
text(connections_summary, s3nietpas, "Soms is het ook moeilijk om iets dat bij je past in het boek te vinden.").
next(connections_summary, s3nietpas, "true", s4).

move(connections_summary, s4, say).
text(connections_summary, s4, "Toen ik het boek las, dacht ik dat het volgende goed bij jou zou passen.").
leds(connections_summary, s4, reset).
next(connections_summary, s4, "true", s5).

move(connections_summary, s5, say).
placeholder_text(connections_summary, s5, llm_connections_summary).
next(connections_summary,  s5, "true",  s6).

move(connections_summary, s6, question).
moveConfig(connections_summary, s6, [type=yesno, context='answer_yesno', umVariable=book_connection_correctness]).
text(connections_summary, s6, "Klopt dit een beetje?").
next(connections_summary, s6, "answer_yes", s7).
next(connections_summary, s6, "answer_no", s7).
next(connections_summary, s6, "answer_dontknow", s7).
next(connections_summary, s6, "fail", s7).

move(connections_summary, s7, question).
moveConfig(connections_summary, s7, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_identified_connections_4]).
text(connections_summary, s7, "Wat klopt het meest en wat het minst?").
next(connections_summary, s7, "success", s8).
next(connections_summary, s7, "fail", s8).

move(connections_summary, s8, say).
text(connections_summary, s8, "Bizar! Het is mooi om te zien hoe jouw beleving van het boek zich ontwikkelt."). 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	 Discussion - favorite personages and events	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(discussion_favorites, [type=placeholder]).
move(discussion_favorites, s1, say).
text(discussion_favorites, s1, "Laten we het boek nog wat dieper in duiken.").
next(discussion_favorites, s1, "true",  s2).

move(discussion_favorites, s2, say).
text(discussion_favorites, s2, "Ik ben zo benieuwd naar een aantal dingen. Bijvoorbeeld").
next(discussion_favorites, s2, "true",  s3).

move(discussion_favorites, s3, continuator).
next(discussion_favorites, s3, [[umVariable=assigned_book_type, filter=green, values=["fiction"]]], s5fiction).
next(discussion_favorites, s3, [[umVariable=assigned_book_type, filter=green, values=["non_fiction"]]], s5nonfiction).
next(discussion_favorites, s3, "true", s5fiction). % default fallback

%%%%%%%%%%%%%%%%%%% Fiction %%%%%%%%%%%%%%%%%%%%%%%
% Favorite character 
move(discussion_favorites, s5fiction, question).
moveConfig(discussion_favorites, s5fiction, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_favorite_personage]).
text(discussion_favorites, s5fiction, "Wie was je favoriete personage in het boek?").
next(discussion_favorites, s5fiction, "success", s6fiction_check).
next(discussion_favorites, s5fiction, "fail", s6fiction_check).

move(discussion_favorites, s6fiction_check, continuator).
next(discussion_favorites, s6fiction_check, [[umVariable=child_favorite_personage, filter=green, values=["weet ik niet", "ik weet het niet", "ik weet niet", "weet ik het niet", "geen idee", "weet ik echt niet", "dat weet ik niet", "ik ben niet zeker", "ik ben er niet zeker van", "weet ik niet zeker", "geen flauw idee", "ik heb geen idee", "geen idee",  "geen benul", "weet het niet precies", "ik weet het echt niet"]]], s11fiction).
next(discussion_favorites, s6fiction_check, "true", s6fiction).

move(discussion_favorites, s6fiction, say).
text(discussion_favorites, s6fiction, "Bizar!").
next(discussion_favorites, s6fiction, "true", s7fiction).

move(discussion_favorites, s7fiction, question).
moveConfig(discussion_favorites, s7fiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s7fiction, "Waarom was dit personage je favoriet? Als je klaar ben met vertellen, druk maar weer op mijn teentje.").
next(discussion_favorites, s7fiction, "success", s7fiction_ready).
next(discussion_favorites, s7fiction, "fail", s7fiction_ready).

move(discussion_favorites, s7fiction_ready, say).
leds(discussion_favorites, s7fiction_ready, direct, ["RightFootLeds"], ["green"]).
moveConfig(discussion_favorites, s7fiction_ready, [eventListener=['true'='RightBumperPressed']]).
next(discussion_favorites, s7fiction_ready, "true", s8fiction).

move(discussion_favorites, s8fiction, question).
moveConfig(discussion_favorites, s8fiction, [type=yesno, context='answer_yesno']).
text(discussion_favorites, s8fiction, "Doet dit personage je misschien denken aan een vriend of soms aan jezelf?").
leds(discussion_favorites, s8fiction, reset).
next(discussion_favorites, s8fiction, "answer_yes", s9fiction_yes).
next(discussion_favorites, s8fiction, "answer_no", s9fiction_no).
next(discussion_favorites, s8fiction, "answer_dontknow", s9fiction_no).
next(discussion_favorites, s8fiction, 'fail', s9fiction_f).

move(discussion_favorites, s9fiction_yes, say).
text(discussion_favorites, s9fiction_yes, "Leuk! Het is interessant om te horen hoe personages in boeken soms herinneringen aan ons eigen leven oproepen.").
next(discussion_favorites, s9fiction_yes, "true", s10fiction_yes).

move(discussion_favorites, s10fiction_yes, say).
text(discussion_favorites, s10fiction_yes, "Bedankt voor het delen! Favoriete personages kunnen echt bijzonder zijn.").
next(discussion_favorites, s10fiction_yes, "true", s11fiction).

move(discussion_favorites, s9fiction_no, say).
text(discussion_favorites, s9fiction_no, "Dat is ook interessant! Elk personage kan ons iets unieks laten zien, zelfs als ze ons niet direct aan iemand herinneren.").
next(discussion_favorites, s9fiction_no, "true", s11fiction).

move(discussion_favorites, s11fiction, say).
text(discussion_favorites, s11fiction, "Ik wil je ook vertellen wat mijn favoriete personage in jouw boek was.").
next(discussion_favorites, s11fiction, "true", s12fiction).

move(discussion_favorites, s12fiction, say).
placeholder_text(discussion_favorites, s12fiction, llm_favorite_character).
next(discussion_favorites, s12fiction, "true", s13fiction).
 
% Favorite event
move(discussion_favorites, s13fiction, question).
moveConfig(discussion_favorites, s13fiction, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_favorite_event]).
text(discussion_favorites, s13fiction, "Welk moment in het boek vond je bijzonder boeiend? Als je klaar ben met vertellen, druk maar weer op mijn teentje.").
next(discussion_favorites, s13fiction, "success", s13fiction_ready).
next(discussion_favorites, s13fiction, "fail", s13fiction_ready).

move(discussion_favorites, s13fiction_ready, say).
leds(discussion_favorites, s13fiction_ready, direct, ["RightFootLeds"], ["green"]).
moveConfig(discussion_favorites, s13fiction_ready, [eventListener=['true'='RightBumperPressed']]).
next(discussion_favorites, s13fiction_ready, "true", s13fiction_check).

move(discussion_favorites, s13fiction_check, continuator).
next(discussion_favorites, s13fiction_check, [[umVariable=child_favorite_event , filter=green, values=["weet ik niet", "ik weet het niet", "ik weet niet", "weet ik het niet", "geen idee", "weet ik echt niet", "dat weet ik niet", "ik ben niet zeker", "ik ben er niet zeker van", "weet ik niet zeker", "geen flauw idee", "ik heb geen idee", "geen idee",  "geen benul", "weet het niet precies", "ik weet het echt niet"]]], s17fiction).
next(discussion_favorites, s13fiction_check, "true", s14fiction).

move(discussion_favorites, s14fiction, say).
text(discussion_favorites, s14fiction, "Aha, dat klinkt als een moment dat echt indruk heeft gemaakt!").
leds(discussion_favorites, s14fiction, reset).
next(discussion_favorites, s14fiction, "true", s15fiction).

move(discussion_favorites, s15fiction, say).
text(discussion_favorites, s15fiction, "Graag deel ik ook wat ik een bijzonder moment vond.").
next(discussion_favorites, s15fiction, "true", s16fiction).

move(discussion_favorites, s16fiction, say).
placeholder_text(discussion_favorites, s16fiction, llm_favorite_event).
next(discussion_favorites, s16fiction, "true", s17fiction).

%Humor
move(discussion_favorites, s17fiction, question).
moveConfig(discussion_favorites, s17fiction, [type=yesno, context='answer_yesno']).
text(discussion_favorites, s17fiction, "Had jij ook een grappig moment in het boek dat je echt aan het lachen maakte?").
next(discussion_favorites, s17fiction, "answer_yes", s18fiction_yes).
next(discussion_favorites, s17fiction, "answer_no", s18fiction_no).
next(discussion_favorites, s17fiction, "answer_dontknow", s18fiction_no).
next(discussion_favorites, s17fiction, "fail", s18fiction_no).

move(discussion_favorites, s18fiction_yes, question).
moveConfig(discussion_favorites, s18fiction_yes, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_funny_4]).
text(discussion_favorites, s18fiction_yes, "Dat is leuk! Vertel, welk moment was dat?").
next(discussion_favorites, s18fiction_yes, "success", s19fiction_yes).
next(discussion_favorites, s18fiction_yes, "fail", s20fiction).

move(discussion_favorites, s19fiction_yes, say).
text(discussion_favorites, s19fiction_yes, "Bizar! Het is geweldig dat je dat moment zo grappig vond. Humor maakt een verhaal zoveel leuker.").
next(discussion_favorites, s19fiction_yes, "true", s20fiction).

move(discussion_favorites, s18fiction_no, say).
text(discussion_favorites, s18fiction_no, "Dat geeft niet. Niet alles hoeft altijd grappig te zijn natuurlijk.").
next(discussion_favorites, s18fiction_no, "true", s20fiction).

% Transition to humor
move(discussion_favorites, s20fiction, say).
text(discussion_favorites, s20fiction, "Ik heb ook een grap.").
next(discussion_favorites, s20fiction, "true", s21).

%%%%%%%%%%%%%%%%%%% Non-fiction %%%%%%%%%%%%%%%%%%%%%%%
% Asking about the most interesting learning
move(discussion_favorites, s5nonfiction, question).
moveConfig(discussion_favorites, s5nonfiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s5nonfiction, "Wat is het meest fascinerende dat je hebt geleerd uit dit boek?").
next(discussion_favorites, s5nonfiction, "success", s6nonfiction).
next(discussion_favorites, s5nonfiction, "fail", s6nonfiction).

move(discussion_favorites, s6nonfiction, say).
text(discussion_favorites, s6nonfiction, "Dat klinkt echt leuk!").
next(discussion_favorites, s6nonfiction, "true", s7nonfiction).

% Following up on why it was interesting
move(discussion_favorites, s7nonfiction, question).
moveConfig(discussion_favorites, s7nonfiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s7nonfiction, "Waarom vond je dat zo interessant?").
next(discussion_favorites, s7nonfiction, "success", s8nonfiction).
next(discussion_favorites, s7nonfiction, "fail", s8nonfiction).

move(discussion_favorites, s8nonfiction, say).
text(discussion_favorites, s8nonfiction, "Bizar!").
next(discussion_favorites, s8nonfiction, "true", s9nonfiction).

% Applying the information
move(discussion_favorites, s9nonfiction, question).
moveConfig(discussion_favorites, s9nonfiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s9nonfiction, "Hoe denk je dat je deze kennis kunt gebruiken in je dagelijks leven, heb je al ideeën?").
next(discussion_favorites, s9nonfiction, "success", s10nonfiction).
next(discussion_favorites, s9nonfiction, "fail", s11nonfiction).

move(discussion_favorites, s10nonfiction, say).
text(discussion_favorites, s10nonfiction, "Dat zijn echt nuttige toepassingen!").
next(discussion_favorites, s10nonfiction, "true", s11nonfiction).

% Additional engagement on the applicability
move(discussion_favorites, s11nonfiction, question).
text(discussion_favorites, s11nonfiction, "Denk je dat je deze informatie ook met je vrienden of familie gaat delen?").
next(discussion_favorites, s11nonfiction, "true", s12nonfiction).

move(discussion_favorites, s12nonfiction, say).
text(discussion_favorites, s12nonfiction, "Geweldig dat je je kennis wilt delen!").
next(discussion_favorites, s12nonfiction, "true", s13nonfiction).

% Question about something surprising or new questions raised by the book
move(discussion_favorites, s13nonfiction, question).
moveConfig(discussion_favorites, s13nonfiction, [type=yesno, context='answer_yesno']).
text(discussion_favorites, s13nonfiction, "Is er iets in het boek dat je verraste of nieuwe vragen bij je opriep?").
next(discussion_favorites, s13nonfiction, "answer_yes", s14nonfiction_yes).
next(discussion_favorites, s13nonfiction, "answer_no", s14nonfiction_no).
next(discussion_favorites, s13nonfiction, "answer_dontknow", s14nonfiction_no).
next(discussion_favorites, s13nonfiction, "fail", s14nonfiction_no).

% Affirmative response for something surprising or new questions
move(discussion_favorites, s14nonfiction_yes, say).
text(discussion_favorites, s14nonfiction_yes, "Dat is echt intrigerend! Het is geweldig dat het boek je aan het denken zet en je nieuwsgierigheid prikkelt.").
next(discussion_favorites, s14nonfiction_yes, "true", s15nonfiction_yes).

% Discuss the surprising element or question further
move(discussion_favorites, s15nonfiction_yes, question).
moveConfig(discussion_favorites, s15nonfiction_yes, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s15nonfiction_yes, "Kun je delen wat dat precies was?").
next(discussion_favorites, s15nonfiction_yes, "success", s16nonfiction_yes).
next(discussion_favorites, s15nonfiction_yes, "fail", s17nonfiction).

% Response to the child's sharing about a surprising element or question
move(discussion_favorites, s16nonfiction_yes, say).
text(discussion_favorites, s16nonfiction_yes, "Wow, dat is echt een scherpe opmerking! Het is altijd spannend om zulke verrassingen in een boek te ontdekken!").
next(discussion_favorites, s16nonfiction_yes, "true", s17nonfiction).

% Response for no significant surprise or new questions
move(discussion_favorites, s14nonfiction_no, say).
text(discussion_favorites, s14nonfiction_no, "Dat is ook prima! Soms biedt een boek gewoon interessante informatie zonder ons te verrassen. Het belangrijkste is dat je er iets van hebt kunnen leren.").
next(discussion_favorites, s14nonfiction_no, "true", s17nonfiction).

% Transition to humor
move(discussion_favorites, s17nonfiction, say).
text(discussion_favorites, s17nonfiction, "Weet je, ik ben soms zo serieus dat ik mijn eigen lach verstop waar ik het niet kan vinden!").
next(discussion_favorites, s17nonfiction, "true", s18nonfiction).

move(discussion_favorites, s18nonfiction, say).
text(discussion_favorites, s18nonfiction, "Nu we het toch over leren hebben, ik ben klaar voor iets luchtigs. Hier komt een grapje!").
next(discussion_favorites, s18nonfiction, "true", s21).

%%%%%%%%%%%%%%%%%%% Both %%%%%%%%%%%%%%%%%%%%%%%
% Humor
move(discussion_favorites, s21, question).
moveConfig(discussion_favorites, s21, [type=openend, context='answer_open', inputModality=[speech=1]]).
placeholder_text(discussion_favorites, s21, llm_joke_question).
next(discussion_favorites, s21, "success", s22).
next(discussion_favorites, s21, "fail", s22).

move(discussion_favorites, s22, say).
placeholder_text(discussion_favorites, s22, llm_joke_punchline).
next(discussion_favorites, s22, "true", s23).

move(discussion_favorites, s23, say).
audio(discussion_favorites, s23, file, "resources/sounds/badum_tss.wav").
next(discussion_favorites, s23, "true", s24).

move(discussion_favorites, s24, question).
moveConfig(discussion_favorites, s24, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s24, "Wat vond je van de grap?").
next(discussion_favorites, s24, "success", s25).
next(discussion_favorites, s24, "fail", s25).

move(discussion_favorites, s25, say).
text(discussion_favorites, s25, "Humor brengt zoveel vreugde, nietwaar? Het maakt verhalen levendiger en onvergetelijker.").
next(discussion_favorites, s25, "true", s26).

% Memorable moment
move(discussion_favorites, s26, say).
text(discussion_favorites, s26, "Weet je wat ik bijzonder vond aan het boek?").
next(discussion_favorites, s26, "true", s27).

move(discussion_favorites, s27, say).
placeholder_text(discussion_favorites, s27, llm_favorite_insight).