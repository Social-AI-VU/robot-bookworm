%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 4  - final session -  intervention                 %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Greeting                                                   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(greeting_4, [type=book, function=chat]).

move(greeting_4, s1, say).
text(greeting_4, s1, "Hallo %first_name% ! Wat fijn om je weer te zien.").
next(greeting_4, s1, "true", s2).

move(greeting_4, s1a, question).
moveConfig(greeting_4, s1a, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(greeting_4, s1a, "Hier komt onze geheime begroeting. Ben je er klaar voor?").
next(greeting_4, s1a, "success", s1b).
next(greeting_4, s1a, "fail", s1b).

move(greeting_4, s1b, say).
audio(greeting_4, s1b, id, handshake_sound).
anim(greeting_4, s1b, id, handshake_motion).
next(greeting_4, s1b, "true", s2).

move(greeting_4, s2, say).
text(greeting_4, s2, "Vandaag is een bijzondere dag, want dit is ons laatste boekgesprek.").
next(greeting_4, s2, "true", s3).

move(greeting_4, s3, question).
moveConfig(greeting_4, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(greeting_4, s3, "Hoe gaat het, heb je er nog zin in?").
next(greeting_4, s3, "success", s4).
next(greeting_4, s3, "fail", s4).

move(greeting_4, s4, say).
text(greeting_4, s4, "Ik heb er zelf heel veel zin in!").
next(greeting_4, s4, "true", s5).

move(greeting_4, s5, continuator).
% In the current design the operator asks the child "hoe ging het met lezen, hoe ver ben je" prior to session 3 and session 4.
% and updates the book_finished flag to yes in case it the child finished reading
% localVariable(book_finished, "yes")  book_finished = yes, book_finished = no
next(greeting_4, s5, [[umVariable=book_finished, filter=green, values=["Yes"]]], s6finished). % filter=green means match. filter=red means anything but
next(greeting_4, s5, [[umVariable=book_finished, filter=green, values=["No"]]], s6inprogress).
next(greeting_4, s5, "true", s6inprogress). % default fallback

move(greeting_4, s6inprogress, question).
moveConfig(greeting_4, s6inprogress, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_progress_text]).
text(greeting_4, s6inprogress, "En hoe ging het lezen van ons boek, eigelijk?").
% Or text(transition_books, s2, "Kun je me vertellen hoe het lezen van dit boek voor jou is geweest?").
next(greeting_4, s6inprogress, "success", s6inprogress_1).
next(greeting_4, s6inprogress, "fail", s6inprogress_1).

move(greeting_4, s6inprogress_1, say).
text(greeting_4, s6inprogress_1, "Wat ben je goed bezig!").
next(greeting_4, s6inprogress_1, "true", s7).

move(greeting_4, s6finished, question).
moveConfig(greeting_4, s6finished, [type=yesno, context='answer_yesno']).
text(greeting_4, s6finished, "Klopt het dat je het hele boek hebt gelezen?").
next(greeting_4, s6finished, 'answer_yes', s6finished_yes).
next(greeting_4, s6finished, 'answer_no', s6finished_no).

move(greeting_4, s6finished_yes, say).
text(greeting_4, s6finished_yes, "Dat is geweldig! Wat knap van je.").
next(greeting_4, s6finished_yes, "true", s7).

move(greeting_4, s6finished_no, say).
text(greeting_4, s6finished_no, "Mijn excuses voor de verwarring! Het was ook niet mijn verwachting dat je het al uit zou hebben.").
next(greeting_4, s6finished_no, "true", s6finished_no_2).

move(greeting_4, s6finished_no_2, question).
moveConfig(greeting_4, s6finished_no_2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_progress_text]).
text(greeting_4, s6finished_no_2, "Hoe ging het lezen sinds onze laatste gesprekje?").
next(greeting_4, s6finished_no_2, "success", s6finished_no_3).
next(greeting_4, s6finished_no_2, "fail", s6finished_no_3).

move(greeting_4, s6finished_no_3, say).
text(greeting_4, s6finished_no_3, "Wat ben je goed bezig! .").
next(greeting_4, s6finished_no_3, "true", s7).

move(greeting_4, s7, question).
moveConfig(greeting_4, s7, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(greeting_4, s7, "En heb je het boek nog vers in je geheugen?").
next(greeting_4, s7, "success", s8).
next(greeting_4, s7, "fail", s8).

move(greeting_4, s8, say).
text(greeting_4, s8, "Prima.").
next(greeting_4, s8, "true", s9).

move(greeting_4, s9, say).
text(greeting_4, s9, "Ik kijk er enorm naar uit om vandaag met jou te praten en samen terug te kijken op wat we allemaal hebben gelezen!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        Discussion - favorite personages and events                  %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(discussion_favorites, [type=placeholder]).
move(discussion_favorites, s1, say).
text(discussion_favorites,  s1, "Ik wil graag nog even over onze boekje kletsen.").
next(discussion_favorites,  s1, "true",  s2).

move(discussion_favorites, s2, continuator).
next(discussion_favorites, s2, [[umVariable=assigned_book_type , filter=green, values=["fiction"]]], s2fiction). % filter=green means match. filter=red means anything but
next(discussion_favorites, s2, [[umVariable=assigned_book_type, filter=green, values=["non_fiction"]]], s2nonfiction).
next(discussion_favorites, s2, "true", s2fiction). % default fallback

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%        Fiction          %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%        Favorite character     %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(discussion_favorites, s2fiction, question).
moveConfig(discussion_favorites, s2fiction, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_favorite_personage]).
text(discussion_favorites, s2fiction, "Wie was je favoriete personage in het boek?").
next(discussion_favorites, s2fiction, "success", s3fiction).
next(discussion_favorites, s2fiction, "fail", s3fiction).

move(discussion_favorites, s3fiction, question).
moveConfig(discussion_favorites, s3fiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s3fiction, "Waarom was dit personage je favoriet? Als je klaar ben met vertellen, druk maar weer op mijn teentje.").
next(discussion_favorites, s3fiction, "success", s3fiction_toe).
next(discussion_favorites, s3fiction, "fail", s3fiction_toe).

move(discussion_favorites, s3fiction_toe, say).
leds(discussion_favorites, s3fiction_toe, direct, ["RightFootLeds"], ["green"]).
moveConfig(discussion_favorites, s3fiction_toe, [eventListener=['true'='RightBumperPressed']]).
next(discussion_favorites, s3toe, "true", s3fiction_followup).

%%%%%%%%%%%%%%%%%%%       Favorite personage      %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(discussion_favorites, s3fiction_followup, question).
moveConfig(discussion_favorites, s3fiction_followup, [type=yesno, context='answer_yesno']).
text(discussion_favorites, s3fiction_followup, "Doet dit personage je misschien denken aan een vriend of soms aan jezelf?").
leds(discussion_favorites, s3fiction_followup, reset).
next(discussion_favorites, s3fiction_followup, "answer_yes", s3fiction_personage_yes).
next(discussion_favorites, s3fiction_followup, "answer_no", s3fiction_personage_no).
next(discussion_favorites, s3fiction_followup, "answer_dontknow", s3fiction_personage_no).
next(discussion_favorites, s3fiction_followup, 'fail', s3fiction_personage_no).

move(discussion_favorites, s3fiction_personage_yes, say).
text(discussion_favorites, s3fiction_personage_yes, "Leuk! Het is interessant om te horen hoe personages in boeken soms herinneringen aan ons eigen leven oproepen.").
next(discussion_favorites, s3fiction_personage_yes, "true", s3fiction_personage_yes_1).

move(discussion_favorites, s3fiction_personage_yes_1, say).
text(discussion_favorites, s3fiction_personage_yes_1, "Bedankt voor het delen! Favoriete personages kunnen echt bijzonder zijn.").
next(discussion_favorites, s3fiction_personage_yes_1, "true", s3fiction_robot_fav).

move(discussion_favorites, s3fiction_personage_no, say).
text(discussion_favorites, s3fiction_personage_no, "Dat is ook interessant! Elk personage kan ons iets unieks laten zien, zelfs als ze ons niet direct aan iemand herinneren.").
next(discussion_favorites, s3fiction_personage_no, "true", s3fiction_robot_fav_1).

move(discussion_favorites, s3fiction_robot_fav_1, say).
text(discussion_favorites, s3fiction_robot_fav_1, "Ik wil je ook vertellen wat mij favoriete personage in jou boek was.").
next(discussion_favorites, s3fiction_robot_fav_1, "true", s3fiction_robot_fav_2).

move(discussion_favorites, s3fiction_robot_fav_2, say).
placeholder_text(discussion_favorites, s3fiction_robot_fav_2, llm_favorite_character).
next(discussion_favorites, s3fiction_robot_fav_2, "true", s4fiction).

 
%%%%%%%%%%%%%%%%%%%       Favorite event         %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(discussion_favorites, s4fiction, question).
moveConfig(discussion_favorites, s4fiction, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_favorite_event]).
text(discussion_favorites, s4fiction, "Welk moment in het boek vond je bijzonder boeiend? Als je klaar ben met vertellen, druk maar weer op mijn teentje.").
next(discussion_favorites, s4fiction, "success", s4fiction_toe).
next(discussion_favorites, s4fiction, "fail", s4fiction_toe).

move(discussion_favorites, s4fiction_toe, say).
leds(discussion_favorites, s4fiction_toe, direct, ["RightFootLeds"], ["green"]).
moveConfig(discussion_favorites, s4fiction_toe, [eventListener=['true'='RightBumperPressed']]).
next(discussion_favorites, s4fiction_toe, "true", s4fiction_1).

move(discussion_favorites, s4fiction_1_c, continuator).
next(discussion_favorites, s4fiction_1_c, [[umVariable=child_favorite_event , filter=green, values=["weet ik niet", "ik weet het niet", "ik weet niet", "weet it het niet", "geen idee", "weet ik echt niet", "dat weet ik niet", "ik ben niet zeker", "ik ben er niet zeker van", "weet ik niet zeker", "geen flauw idee", "ik heb geen idee", "geen benul", "weet het niet precies", "ik weet het echt niet"]]], s4fiction_4).
next(discussion_favorites, s4fiction_1_c, "true", s4fiction_1). % default fallback

move(discussion_favorites, s4fiction_1, say).
text(discussion_favorites, s4fiction_1, "Aha, dat klinkt als een moment dat echt indruk heeft gemaakt!").
leds(discussion_favorites, s4fiction_1, reset).
next(discussion_favorites, s4fiction_1, "true", s4fiction_2).

move(discussion_favorites, s4fiction_2, question).
moveConfig(discussion_favorites, s4fiction_2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_event_description]).
text(discussion_favorites, s4fiction_2, "Kun je uitleggen wat er zo speciaal was aan die gebeurtenis? En je mag weer mijn teentje drukken als je klaar bent.").
next(discussion_favorites, s4fiction_2, "success", s4fiction_3).
next(discussion_favorites, s4fiction_2, "fail", s4fiction_3).

move(discussion_favorites, s4fiction_2_c, continuator).
next(discussion_favorites, s4fiction_2_c, [[umVariable=child_event_description , filter=green, values=["weet ik niet", "ik weet het niet", "ik weet niet", "weet it het niet", "geen idee", "weet ik echt niet", "dat weet ik niet", "ik ben niet zeker", "ik ben er niet zeker van", "weet ik niet zeker", "geen flauw idee", "ik heb geen idee", "geen benul", "weet het niet precies", "ik weet het echt niet"]]], s4fiction_4).
next(discussion_favorites, s4fiction_2_c, "true", s4fiction_3). % default fallback

move(discussion_favorites, s4fiction_3, say).
text(discussion_favorites, s4fiction_3, "Inderdaad, dat is echt een bijzonder moment! Ik begrijp goed waarom het je zo heeft geraakt.").
next(discussion_favorites, s4fiction_3, "true", s4fiction_3_a).

move(discussion_favorites, s4fiction_4, say).
text(discussion_favorites, s4fiction_4, "Eigenlijk, wil ik mijn favoriete moment ook graag delen.").
next(discussion_favorites, s4fiction_4, "true", s4fiction_5).

move(discussion_favorites, s4fiction_5, say).
placeholder_text(discussion_favorites, s4fiction_5, llm_favorite_event).
next(discussion_favorites, s4fiction_5, "true", s6fiction).

%%%%%%%%%%%%%%%%%%%       Humor               %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 

move(discussion_favorites, s6fiction, question).
moveConfig(discussion_favorites, s6fiction, [type=yesno, context='answer_yesno']).
text(discussion_favorites, s6fiction, "Had jij ook een grappig moment in het boek dat je echt aan het lachen maakte?").
next(discussion_favorites, s6fiction, "answer_yes", s7fiction_yes).
next(discussion_favorites, s6fiction, "answer_no", s7fiction_no).
next(discussion_favorites, s6fiction, "fail", s7fiction_no).

move(discussion_favorites, s7fiction_yes, question).
moveConfig(discussion_favorites, s7fiction_yes, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_funny_4]).
text(discussion_favorites, s7fiction_yes, "Dat is leuk! Vertel, welk moment was dat? En druk op miin teenje als je klaar bent.").
next(discussion_favorites, s7fiction_yes, "success", s8fiction_yes).
next(discussion_favorites, s7fiction_yes, "fail", s8fiction_yes).

move(discussion_favorites, s7fiction_yes_toe, say).
leds(discussion_favorites, s7fiction_yes_toe, direct, ["RightFootLeds"], ["green"]).
moveConfig(discussion_favorites, s7fiction_yes_toe, [eventListener=['true'='RightBumperPressed']]).
next(discussion_favorites, s7fiction_yes_toe, "true", s4fiction_1).

move(discussion_favorites, s8fiction_yes, say).
text(discussion_favorites, s8fiction_yes, "Facinierend en bizar! Het is geweldig dat je dat moment zo grappig vond. Humor maakt een verhaal zoveel leuker.").
leds(discussion_favorites, s8fiction_yes, reset).
next(discussion_favorites, s8fiction_yes, "true", s8fiction_joke_transition).

move(discussion_favorites, s7fiction_no, say).
text(discussion_favorites, s7fiction_no, "Dat geeft niet. Mag ik je vertellen wat ik grappig vond?").
next(discussion_favorites, s7fiction_no, "true", s8fiction_joke_transition).

% Transition to humor
move(discussion_favorites, s8fiction_joke_transition, say).
text(discussion_favorites, s8fiction_joke_transition, "Ik wil ook delen wat ik grappig vond.").
next(discussion_favorites, s8fiction_joke_transition, "true", tell_joke).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%    Non Fiction          %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Asking about the most interesting learning
move(discussion_favorites, s2nonfiction, question).
moveConfig(discussion_favorites, s2nonfiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s2nonfiction, "Wat is het meest fascinerende dat je hebt geleerd uit dit boek? Vertel eens!").
next(discussion_favorites, s2nonfiction, "success", s3nonfiction_intro).
next(discussion_favorites, s2nonfiction, "fail", s3nonfiction_intro).


move(discussion_favorites, s3nonfiction_intro, say).
text(discussion_favorites, s3nonfiction_intro, "Dat klinkt echt leuk!").
next(discussion_favorites, s3nonfiction_intro, "true", s3nonfiction).

% Following up on why it was interesting
move(discussion_favorites, s3nonfiction, question).
moveConfig(discussion_favorites, s3nonfiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s3nonfiction, "Kun je uitleggen waarom je dat zo interessant vond?").
next(discussion_favorites, s3nonfiction, "success", s4nonfiction_intro).
next(discussion_favorites, s3nonfiction, "fail", s4nonfiction_intro).


move(discussion_favorites, s4nonfiction_intro, say).
text(discussion_favorites, s4nonfiction_intro, "Fascinerend!").
next(discussion_favorites, s4nonfiction_intro, "true", s4nonfiction).

% Applying the information
move(discussion_favorites, s4nonfiction, question).
moveConfig(discussion_favorites, s4nonfiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s4nonfiction, "Hoe denk je dat je deze kennis kunt gebruiken in je dagelijks leven, heb je al ideeën?").
next(discussion_favorites, s4nonfiction, "success", s5nonfiction_intro).
next(discussion_favorites, s4nonfiction, "fail", s5nonfiction_intro).

move(discussion_favorites, s5nonfiction_intro, say).
text(discussion_favorites, s5nonfiction_intro, "Dat zijn echt nuttige toepassingen!").
next(discussion_favorites, s5nonfiction_intro, "true", s5nonfiction).

% Additional engagement on the applicability
move(discussion_favorites, s5nonfiction, question).
text(discussion_favorites, s5nonfiction, "Denk je dat je deze informatie ook met je vrienden of familie gaat delen?").
next(discussion_favorites, s5nonfiction, "true", s6nonfiction_intro).

move(discussion_favorites, s6nonfiction_intro, say).
text(discussion_favorites, s6nonfiction_intro, "Geweldig dat je je kennis wilt delen!").
next(discussion_favorites, s6nonfiction_intro, "true", s6nonfiction).

% Question about something surprising or new questions raised by the book
move(discussion_favorites, s6nonfiction, question).
moveConfig(discussion_favorites, s6nonfiction, [type=yesno, context='answer_yesno']).
text(discussion_favorites, s6nonfiction, "Is er iets in het boek dat je verraste of nieuwe vragen bij je opriep?").
next(discussion_favorites, s6nonfiction, "answer_yes", s6nonfiction_yes).
next(discussion_favorites, s6nonfiction, "answer_no", s6nonfiction_no).
next(discussion_favorites, s6nonfiction, "fail", s6nonfiction_no).

% Affirmative response for something surprising or new questions
move(discussion_favorites, s6nonfiction_yes, say).
text(discussion_favorites, s6nonfiction_yes, "Dat is echt intrigerend! Het is geweldig dat het boek je aan het denken zet en je nieuwsgierigheid prikkelt.").
next(discussion_favorites, s6nonfiction_yes, "true", s7nonfiction_discuss).

% Discuss the surprising element or question further
move(discussion_favorites, s7nonfiction_discuss, question).
moveConfig(discussion_favorites, s7nonfiction_discuss, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s7nonfiction_discuss, "Kun je delen wat dat precies was?").
next(discussion_favorites, s7nonfiction_discuss, "success", s7nonfiction_discuss_conclude).
next(discussion_favorites, s7nonfiction_discuss, "fail", s7nonfiction_discuss_conclude).

% Response to the child's sharing about a surprising element or question
move(discussion_favorites, s7nonfiction_discuss_conclude, say).
text(discussion_favorites, s7nonfiction_discuss_conclude, "Wow, dat is echt een scherpe opmerking! Het is altijd spannend om zulke verrassingen in een boek te ontdekken!").
next(discussion_favorites, s7nonfiction_discuss_conclude, "true", s8nonfiction_joke_transition).

% Response for no significant surprise or new questions
move(discussion_favorites, s6nonfiction_no, say).
text(discussion_favorites, s6nonfiction_no, "Dat is ook prima! Soms biedt een boek gewoon interessante informatie zonder ons te verrassen. Het belangrijkste is dat je er iets van hebt kunnen leren.").
next(discussion_favorites, s6nonfiction_no, "true", s8nonfiction_joke_transition).

% Transition to humor
move(discussion_favorites, s8nonfiction_joke_transition, say).
text(discussion_favorites, s8nonfiction_joke_transition, "Weet je, ik ben soms zo serieus dat ik mijn eigen lach verstop waar ik het niet kan vinden!").
next(discussion_favorites, s8nonfiction_joke_transition, "true", s8nonfiction_joke_transition).

move(discussion_favorites, s8nonfiction_joke_transition, say).
text(discussion_favorites, s8nonfiction_joke_transition, "Nu we het toch over leren hebben, ik ben klaar voor iets luchtigs. Hier komt een grapje!").
next(discussion_favorites, s8nonfiction_joke_transition, "true", tell_joke).

%%%%%%%%%%%              Both          %%%%%%%%%%%%%%%%%%%%%%%%%%
% Humor
move(discussion_favorites, tell_joke, question).
moveConfig(discussion_favorites, tell_joke, [type=openend, context='answer_open', inputModality=[speech=1]]).
placeholder_text(discussion_favorites, tell_joke, llm_joke_question).
next(discussion_favorites, tell_joke, "success", tell_joke_3).
next(discussion_favorites, tell_joke, "fail", tell_joke_3).

move(discussion_favorites, tell_joke_3, say).
placeholder_text(discussion_favorites, tell_joke_3, llm_joke_punchline).
next(discussion_favorites, tell_joke_3, "true", joke_react).

move(discussion_favorites, joke_react, question).
moveConfig(discussion_favorites, joke_react, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, joke_react, "Grappig toch? Wat vond je ervan?").
next(discussion_favorites, joke_react, "success", joke_end).
next(discussion_favorites, joke_react, "fail", joke_end).

move(discussion_favorites, joke_end, say).
text(discussion_favorites, joke_end, "Humor brengt zoveel vreugde, nietwaar? Het maakt verhalen levendiger en onvergetelijker.").
next(discussion_favorites, joke_end, "true", s_favorite_insight).

% Memorable moment
move(discussion_favorites, s_favorite_insight, question).
moveConfig(discussion_favorites, s_favorite_insight, [type=openend, context='answer_open', inputModality=[speech=1]], umVariable=child_memorable_moment).
text(discussion_favorites, s_favorite_insight, "Eigenlijk, wat denk je dat je over een jaar of zo van dit boek zult herinneren?").
next(discussion_favorites, s_favorite_insight, "success", s2_favorite_insight_c).
next(discussion_favorites, s_favorite_insight, "fail", s2_favorite_insight_c).

move(discussion_favorites, s_favorite_insight_c, continuator).
next(discussion_favorites, s_favorite_insight_c, [[umVariable=child_memorable_moment , filter=green, values=["weet ik niet", "ik weet het niet", "ik weet niet", "weet it het niet", "geen idee", "weet ik echt niet", "dat weet ik niet", "ik ben niet zeker", "ik ben er niet zeker van", "weet ik niet zeker", "geen flauw idee", "ik heb geen idee", "geen benul", "weet het niet precies", "ik weet het echt niet"]]], robots_favorite_insight_1).
next(discussion_favorites, s_favorite_insight_c, "true", s2_favorite_insight). % default fallback

move(discussion_favorites, s2_favorite_insight, question).
moveConfig(discussion_favorites, s2_favorite_insight, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s2_favorite_insight, "Waarom is dit zo bijzonder herinneringswaardig?").
next(discussion_favorites, s2_favorite_insight, "success", s3_favorite_insight).
next(discussion_favorites, s2_favorite_insight, "fail", s3_favorite_insight).

move(discussion_favorites, s3_favorite_insight, say).
text(discussion_favorites, s3_favorite_insight, "Bizar").
next(discussion_favorites, s3_favorite_insight, "true", robots_favorite_insight_1).

move(discussion_favorites, robots_favorite_insight_1, say).
text(discussion_favorites, robots_favorite_insight_1, "Even nadenken welke moment uit dit boek voor mij meest onvergetelijker is.").
next(discussion_favorites, robots_favorite_insight_1, "true", robots_favorite_insight_2).

move(discussion_favorites, robots_favorite_insight_2, say).
placeholder_text(discussion_favorites, robots_favorite_insight, llm_favorite_insight).
 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 4  - connections summary   LLM                     %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(connections_summary, [type=placeholder]).
move(connections_summary, s1, say).
text(connections_summary, s1, "We hebben het al gehad over zoveel leuke dingen in ons boek!").
next(connections_summary, s1, "true", s2).

move(connections_summary, s2, say).
text(connections_summary, s2, "Ik ga weer wat vragjes over het boek stellen, en met aandacht luisteren. En als je klaar bent met vertellen, kun je op mijn teen drukken onder het groene lampje").
next(connections_summary, s2, "true", s3).

move(connections_summary, s2, question).
moveConfig(connections_summary, s2, [type=openend, context='answer_open', inputModality=[speech=1]], umVariable=child_book_opinion_4).
text(connections_summary, s2, "Nu dat je meer van het boek hebt gelezen, heb je dan meer verbindingen gezien tussen wat je leuk vindt en wat er in het boek gebeurt?").
next(connections_summary, s2, "success", s3toe).
next(connections_summary, s2, "fail", s3toe).

move(connections_summary, s3toe, say).
leds(connections_summary, s3toe, direct, ["RightFootLeds"], ["green"]).
moveConfig(connections_summary, s3toe, [eventListener=['true'='RightBumperPressed']]).
next(connections_summary, s3toe, "true", s3).

move(connections_summary, s3, say).
text(connections_summary, s3, "Dat is interessant! Het is altijd bijzonder om te zien hoe een verhaal kan aansluiten bij onze eigen interesses.").
leds(connections_summary, s3, reset).
next(connections_summary, s3, "true", s4).

move(connections_summary, s4, say).
text(connections_summary, s4, "Laat me eens kijken welke verbindingen ik zelf had bedacht toen ik dit boek voor jou uitkoos.").
next(connections_summary, s4, "true", s5).

move(connections_summary, s5, say).
placeholder_text(connections_summary, s5, llm_connections_summary).
next(connections_summary,  s5, "true",  s6).

%%% Asking the child's opinion on these connections
move(connections_summary, s6, question).
moveConfig(connections_summary, s6, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(connections_summary, s6, "Wat denk je van de verbindingen die ik zag : lijken die een beetje op wat jij had ontdekt?").
next(connections_summary, s6, "success", s7).
next(connections_summary, s6, "fail", s7).

%%% Reflecting on the child's response
move(connections_summary, s7, say).
text(connections_summary, s7, "Dat is echt interessant om te horen! Het is mooi om te zien hoe jouw beleving van het boek zich ontwikkelt."). 
next(connections_summary, s7, "true", s8).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%$
%%%%%%%%%%%%%%%%%%%    Summer Reading Plans    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(summer_plans, [type=book, function=chat]).

move(summer_plans, s1, say).
text(summer_plans, s1, "En nu even genoeg over wat al gelezen hebben en nog even over leuker plannen voor zonnige toekomst!").
next(summer_plans, s1, "true", s1a).

%TODO: add a joke about summer and reading
move(summer_plans, s1a, say).
text(summer_plans, s1a, "En heb nog een grapje voor je. Grapje !").
next(summer_plans, s1a, "true", s1b).

move(summer_plans, s1b, question).
moveConfig(summer_plans, s1b, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(summer_plans, s1b, "Grappig, heh?").
next(summer_plans, s1b, "success", s2).
next(summer_plans, s1b, "fail", s2).

move(summer_plans, s2, question).
moveConfig(summer_plans, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(summer_plans, s2, "Eigelijk, wat ben je van plan te lezen tijdens de zomer?").
next(summer_plans, s2, "success", s2a).
next(summer_plans, s2, "fail", s2a).

move(summer_plans, s2a, say).
text(summer_plans, s2a, "Bedankt voor het delen!").
next(summer_plans, s2a, "true", s3).

move(summer_plans, s3, say).
text(summer_plans, s3, "En nu even iets anders.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%    Future Reading Recommendation    %%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(reading_recommendation, [type=book, function=chat]).
move(reading_recommendation, s1, say).
text(reading_recommendation, s1, "Ik heb ook een verassing voor je. Net als je vroeger, mag je nut de doek snel afhalen!").
next(reading_recommendation, s1, "true", s2).
 
move(reading_recommendation, s2, say).
audio(reading_recommendation, s2, file, "resources/sounds/drum_roll.wav").
next(reading_recommendation, s2, "true",  s3).

move(reading_recommendation, s3, say).
text(reading_recommendation, s3, "Als alles goed is gegaan, heb je een foto van mij gekregen - en een lijst met boeken die ik speciaal voor jou wil aanbevelen.").
next(reading_recommendation, s3, "true", s4).

move(reading_recommendation, s4, say).
text(reading_recommendation, s4, "Ik hoop dat dit onze gezamenlijke boekreis gedenkwaardig zal maken.").
next(reading_recommendation, s4, "true", s2).

 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%    Library Advertisement    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(library_ad, [type=book, function=chat]).

move(library_ad, s1, question).
moveConfig(library_ad, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(library_ad, s1, "Eigenlijk, wist je dat je dit boek en vele andere boeken in de bibliotheek kunt vinden, inclusief het boek dat je met mij hebt gelezen en ook deze nieuwe boeken?").
next(library_ad, s1, "success", s2).
next(library_ad, s1, "fail", s2).

move(library_ad, s1, say).
text(library_ad, s1, " Ik hoop dat je je bibliotheekkaart ga gebruiken en daar nog veel andere geweldige boeken zult vinden.").
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%    Farewell    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(goodbye_4, [type=book, function=chat]).
move(goodbye_4, s1, say).
text(goodbye_4, s1, "En nu is het echt tijd om afscheid te nemen. Onze boekgesprekken zijn voor dit jaar voorbij. Maar wie weet - misschien zien we elkaar weer. Dat zou ik heel leuk vinden!").
next(goodbye_4, s1, "true", s2).

move(goodbye_4, s2, say).
text(goodbye_4, s2, "Hier komt onze geheime begroeting nog één keer en voor de laatste keer.").
next(goodbye_4, s2, "true", s3).

move(goodbye_4, s3, say).
audio(goodbye_4, s3, id, handshake_sound).
anim(goodbye_4, s3, id, handshake_motion).
next(goodbye_4, s3, "true", s4).

move(goodbye_4, s4, say).
text(goodbye_4, s4, "Bedankt and tot ziens, lieve %first_name%.").
