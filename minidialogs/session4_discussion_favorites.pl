%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 4  discussion_favorites                            %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Work IN PROGRESS

minidialog(discussion_favorites, [type=placeholder]).
move(discussion_favorites, s1, say).
text(discussion_favorites,  s1, "Ik wil graag voor even over onze boekje kletsen.").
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
moveConfig(discussion_favorites, s2fiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s2fiction, "Wie was jouw favoriete personage in het boek?").
next(discussion_favorites, s2fiction, "success", s3fiction).
next(discussion_favorites, s2fiction, "fail", s3fiction).

move(discussion_favorites, s3fiction, question).
moveConfig(discussion_favorites, s3fiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s3fiction, "Waarom was dit personage jouw favoriet, wat maakte het speciaal voor jou?").
next(discussion_favorites, s3fiction, "success", s3fiction_followup).
next(discussion_favorites, s3fiction, "fail", s3fiction_followup).

%%%%%%%%%%%%%%%%%%%       Favorite personage      %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(discussion_favorites, s3fiction_followup, question).
moveConfig(discussion_favorites, s3fiction_followup, [type=yesno, context='answer_yesno']).
text(discussion_favorites, s3fiction_followup, "Doet dit personage je misschien denken aan een vriend of soms aan jezelf?").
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
next(discussion_favorites, s3fiction_personage_no, "true", s3fiction_robot_fav).

move(discussion_favorites, s3fiction_robot_fav, say).
placeholder_text(discussion_favorites, s3fiction_robot_fav, llm_favorite_character).
next(discussion_favorites, s3fiction_robot_fav, "true", s4fiction).

    
%%%%%%%%%%%%%%%%%%%       Favorite event         %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(discussion_favorites, s4fiction, question).
moveConfig(discussion_favorites, s4fiction, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s4fiction, "Welk moment in het boek vond je bijzonder boeiend?").
next(discussion_favorites, s4fiction, "success", s4fiction_1).
next(discussion_favorites, s4fiction, "fail", s4fiction_1).
%TODO add listening and button

move(discussion_favorites, s4fiction_1, say).
text(discussion_favorites, s4fiction_1, "Aha, dat klinkt als een moment dat echt indruk heeft gemaakt!").
next(discussion_favorites, s4fiction_1, "true", s4fiction_2).

move(discussion_favorites, s4fiction_2, question).
moveConfig(discussion_favorites, s4fiction_2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s4fiction_2, "Kun je uitleggen wat er zo speciaal was aan die gebeurtenis?").
next(discussion_favorites, s4fiction_2, "success", s4fiction_3).
next(discussion_favorites, s4fiction_2, "fail", s4fiction_3).

move(discussion_favorites, s4fiction_3, say).
text(discussion_favorites, s4fiction_3, "Inderdaad, dat is echt een bijzonder moment! Ik begrijp goed waarom het je zo heeft geraakt.").
next(discussion_favorites, s4fiction_3, "true", s4fiction_4).

move(discussion_favorites, s4fiction_4, say).
placeholder_text(discussion_favorites, s4fiction_4, llm_favorite_event).
next(discussion_favorites, s4fiction_4, "true", s6fiction).

%%%%%%%%%%%%%%%%%%%       Humor               %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 

move(discussion_favorites, s6fiction, question).
moveConfig(discussion_favorites, s6fiction, [type=yesno, context='answer_yesno']).
text(discussion_favorites, s6fiction, "Had jij ook een grappig moment in het boek dat je echt aan het lachen maakte?").
next(discussion_favorites, s6fiction, "answer_yes", s7fiction_yes).
next(discussion_favorites, s6fiction, "answer_no", s7fiction_no).
next(discussion_favorites, s6fiction, "fail", s7fiction_no).

move(discussion_favorites, s7fiction_yes, question).
moveConfig(discussion_favorites, s7fiction_yes, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s7fiction_yes, "Dat is leuk! Vertel, welk moment was dat?").
next(discussion_favorites, s7fiction_yes, "success", s8fiction_yes).
next(discussion_favorites, s7fiction_yes, "fail", s8fiction_yes).
%TODO add listening and button

move(discussion_favorites, s8fiction_yes, say).
text(discussion_favorites, s8fiction_yes, "Grappig hè? Het is geweldig dat je dat moment zo grappig vond. Humor maakt een verhaal zoveel leuker.").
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
text(discussion_favorites, s8nonfiction_joke_transition, "Nu we het toch over leren hebben, ink ben klaar voor iets luchtigs. Hier komt een grapje!").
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
moveConfig(discussion_favorites, s_favorite_insight, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s_favorite_insight, "Eigelijk, wat denk je dat je over een jaar of zo van dit boek zult herinneren?").
next(discussion_favorites, s_favorite_insight, "success", s2_favorite_insight).
next(discussion_favorites, s_favorite_insight, "fail", s2_favorite_insight).

move(discussion_favorites, s2_favorite_insight, question).
moveConfig(discussion_favorites, s2_favorite_insight, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(discussion_favorites, s2_favorite_insight, "Waarom is dit zo bijzonder herinneringswaardig?").
next(discussion_favorites, s2_favorite_insight, "success", s3_favorite_insight).
next(discussion_favorites, s2_favorite_insight, "fail", s3_favorite_insight).

move(discussion_favorites, s3_favorite_insight, say).
text(discussion_favorites, s3_favorite_insight, "Bizar").
next(discussion_favorites, s3_favorite_insight, "true", robots_favorite_insight).

move(discussion_favorites, robots_favorite_insight, say).
placeholder_text(discussion_favorites, robots_favorite_insight, llm_favorite_insight).




