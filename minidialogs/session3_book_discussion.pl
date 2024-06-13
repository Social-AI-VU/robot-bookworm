%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	  Session 3: Book Discussion Minidialogs	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	                Connection		   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(book_discussion_connections, [type=book, function=connection]).

move(book_discussion_connections, s1, question).
moveConfig(book_discussion_connections, s1, [type=yesno, context='answer_yesno']).
text(book_discussion_connections, s1, "Heb je tijdens het lezen iets opgemerkt dat te maken heeft met dingen die je leuk of interessant vindt?").
next(book_discussion_connections, s1, 'answer_yes', s2y).
next(book_discussion_connections, s1, 'answer_no', s2n).
next(book_discussion_connections, s1, 'answer_dontknow', s2n).
next(book_discussion_connections, s1, 'fail', s2n).

move(book_discussion_connections, s2y, say).
text(book_discussion_connections, s2y, "Dat is echt boeiend! Het is altijd speciaal als een boek iets persoonlijks raakt.").
next(book_discussion_connections, s2y, "true", s3y).

move(book_discussion_connections, s3y, question).
moveConfig(book_discussion_connections, s3y, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(book_discussion_connections, s3y, "Wat vond je vooral interessant of leuk?").
next(book_discussion_connections, s3y, "success", s6).
next(book_discussion_connections, s3y, "fail", s6).

move(book_discussion_connections, s2n, say).
text(book_discussion_connections, s2n, "Dat is prima. Soms zie je misschien niet meteen iets dat je aanspreekt of dat meteen klikt.").
next(book_discussion_connections, s2n, "true", s3n).

move(book_discussion_connections, s3n, say).
text(book_discussion_connections, s3n, "Denk eens na over je hobby's of activiteiten die je leuk vindt.").
next(book_discussion_connections, s3n, "true", s4n).

move(book_discussion_connections, s4n, question).
moveConfig(book_discussion_connections, s4n, [type=yesno, context='answer_yesno']).
text(book_discussion_connections, s4n, "Was er iets in het boek, zoals een personage of gebeurtenis, dat je deed denken aan deze dingen?").
next(book_discussion_connections, s4n, 'answer_yes', s5ny).
next(book_discussion_connections, s4n, 'answer_no', s5nn).
next(book_discussion_connections, s4n, 'answer_dontknow', s5nn).
next(book_discussion_connections, s4n, 'fail', s5nn).

move(book_discussion_connections, s5ny, question).
moveConfig(book_discussion_connections, s5ny, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(book_discussion_connections, s5ny, "Bizar! Vertel.").
next(book_discussion_connections, s5ny, "success", s6).
next(book_discussion_connections, s5ny, "fail", s6).

move(book_discussion_connections, s6, say).
text(book_discussion_connections, s6, "Bedankt voor het delen! Het is leuk als iets in het boek je aanspreekt.").

move(book_discussion_connections, s5nn, say).
text(book_discussion_connections, s5nn, "Hopelijk als je verder leest, kom je wel iets tegen dat goed bij jou past.").


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Opinion			   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(book_discussion_opinion, [type=placeholder]).
move(book_discussion_opinion, s1, say).
text(book_discussion_opinion, s1, "Laten we het boek verder induiken.").
next(book_discussion_opinion, s1, "true", s2).

move(book_discussion_opinion, s2, question).
moveConfig(book_discussion_opinion, s2, [type=yesno, context='answer_yesno']).
text(book_discussion_opinion, s2, "Mag ik beginnen door te vertellen wat ik van jou boek vond?").
next(book_discussion_opinion, s2, 'answer_yes', s3y).
next(book_discussion_opinion, s2, 'answer_no', s3n).
next(book_discussion_opinion, s2, 'answer_dontknow', s3n).
next(book_discussion_opinion, s2, 'fail', s4y).

% Robot first - child second
move(book_discussion_opinion, s3y, say).
text(book_discussion_opinion, s3y, "Super, dankje!").
next(book_discussion_opinion, s3y, "true", s4y).

move(book_discussion_opinion, s4y, say).
text(book_discussion_opinion, s4y, "Dit is mijn mening").
next(book_discussion_opinion, s4y, "true", s5y).

move(book_discussion_opinion, s5y, say).
placeholder_text(book_discussion_opinion, s5y, llm_book_opinion).
next(book_discussion_opinion, s5y, "true", s6y).

move(book_discussion_opinion, s6y, say).
text(book_discussion_opinion, s6y, "Nou, ik ben ook erg benieuwd naar je mening. Ik ga aandachtig luisteren. En als je klaar bent met vertellen, kun je op mijn teen drukken onder het groene lampje.").
next(book_discussion_opinion, s6y, "true", s6y_q).

move(book_discussion_opinion, s6y_q, question).
moveConfig(book_discussion_opinion, s6y_q, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_opinion]).
text(book_discussion_opinion, s6y_q, "En jij %first_name%, welk deel van het boek vind jij bijzonder interessant? ").
next(book_discussion_opinion, s6y_q, "success", s6y_toe).
next(book_discussion_opinion, s6y_q, "fail", s6y_toe).

move(book_discussion_opinion, s6y_toe, say).
leds(book_discussion_opinion, s6y_toe, direct, ["RightFootLeds"], ["green"]).
moveConfig(book_discussion_opinion, s6y_toe, [eventListener=['true'='RightBumperPressed']]).
next(book_discussion_opinion, s6y_toe, "true", s6y_c).

move(book_discussion_opinion, s6y_c, continuator).
next(book_discussion_opinion, s6y_c, [[umVariable=child_book_opinion , filter=green, values=["weet ik niet", "ik weet het niet", "ik weet niet", "weet it het niet", "geen idee", "weet ik echt niet", "dat weet ik niet", "ik ben niet zeker", "ik ben er niet zeker van", "weet ik niet zeker", "geen flauw idee", "ik heb geen idee", "geen benul", "weet het niet precies", "ik weet het echt niet"]]], s6y_dontknow). % filter=green means match. filter=red means anything but "
next(book_discussion_opinion, s6y_c, "true", s7y1). % default fallback

move(book_discussion_opinion, s6y_dontknow, say).
text(book_discussion_opinion, s6y_dontknow, "Geen zorgen, soms is het ook lastig om zoiets te weten. Maar ik zou het echt leuk vinden als je voor de volgende vragen probeert wel iets te bedenken. Bij mij zijn er geen foute antwoorden en ik ben heel benieuwd naar jouw gedachten. En nu, gaan we lekker door.").

move(book_discussion_opinion, s7y1, say).
text(book_discussion_opinion, s7y1, "Bizar!").
leds(book_discussion_opinion, s7y1, reset).
next(book_discussion_opinion, s7y1, "true", s8y).

move(book_discussion_opinion, s8y, question).
moveConfig(book_discussion_opinion, s8y, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_opinion]).
text(book_discussion_opinion, s8y, "Waarom vind je dat interessant? Je mag op mijn teen drukken als je klaar bent.").
next(book_discussion_opinion, s8y, "success", s8toe).
next(book_discussion_opinion, s8y, "fail", s8toe).

move(book_discussion_opinion, s8toe, say).
leds(book_discussion_opinion, s8toe, direct, ["RightFootLeds"], ["green"]).
moveConfig(book_discussion_opinion, s8toe, [eventListener=['true'='RightBumperPressed']]).
next(book_discussion_opinion, s6y_toe, "true", s9y).

move(book_discussion_opinion, s9y, say).
text(book_discussion_opinion, s9y, "Ik snap wat je bedoelt.").
leds(book_discussion_opinion, s9y, reset).
next(book_discussion_opinion, s9y, "true", s10y).

move(book_discussion_opinion, s10y, say).
text(book_discussion_opinion, s10y, "Dank je wel voor het delen! Ik vind het echt leuk om te horen wat jou aantrekt in dit boek.").

% Child first - robot second
move(book_discussion_opinion, s3n, say).
text(book_discussion_opinion, s3n, "Geen probleem, ik hoor graag eerst jouw gedachten!").
next(book_discussion_opinion, s3n, "true", s4n).

move(book_discussion_opinion, s4n, question).
moveConfig(book_discussion_opinion, s4n, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_opinion]).
text(book_discussion_opinion, s4n, "Wat vind jij eigenlijk van het boek %first_name%?").
next(book_discussion_opinion, s4n, "success", s5n).
next(book_discussion_opinion, s4n, "fail", s5n).

move(book_discussion_opinion, s5n, say).
text(book_discussion_opinion, s5n, "Bizar!").
next(book_discussion_opinion, s5n, "true", s6n).

move(book_discussion_opinion, s6n, question).
moveConfig(book_discussion_opinion, s6n, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_opinion]).
text(book_discussion_opinion, s6n, "Waarom vind je dat deel van het boek aansprekend? Ik ga aandachtig luisteren. En als je klaar bent met vertellen, kun je op mijn teen drukken onder het groene lampje.").
next(book_discussion_opinion, s6n, "success", s7n).
next(book_discussion_opinion, s6n, "fail", s7n).

move(book_discussion_opinion, s7n, say).
leds(book_discussion_opinion, s7n, direct, ["RightFootLeds"], ["green"]).
moveConfig(book_discussion_opinion, s7n, [eventListener=['true'='RightBumperPressed']]).
next(book_discussion_opinion, s7n, "true", s7n_2).

move(book_discussion_opinion, s7n_2, say).
text(book_discussion_opinion, s7n_2, "Ik snap wat je bedoelt.").
leds(book_discussion_opinion, s7n_2, reset).
next(book_discussion_opinion, s7n_2, "true", s8n).

move(book_discussion_opinion, s8n, say).
text(book_discussion_opinion, s8n, "Nu ikke").
next(book_discussion_opinion, s8n, "true", s9n).

move(book_discussion_opinion, s9n, say).
text(book_discussion_opinion, s9n, "Dit is mijn mening").
next(book_discussion_opinion, s9n, "true", s10n).

move(book_discussion_opinion, s10n, say).
placeholder_text(book_discussion_opinion, s10n, llm_book_opinion).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Interest Discussion		   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(book_discussion_interest, [type=placeholder]).

move(book_discussion_interest, s1, say).
placeholder_text(book_discussion_interest, s1, llm_interest_observation).
next(book_discussion_interest, s1, "true", s2_0).

move(book_discussion_interest, s2_0, say).
text(book_discussion_interest, s2_0, "En nog een vraagje voor je. Ik ga aandachtig luisteren. En als je klaar bent met vertellen, kun je op mijn teen drukken onder het groene lampje.").
next(book_discussion_interest, s2_0, "true", s2).

move(book_discussion_interest, s2, question).
moveConfig(book_discussion_interest, s2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_discussion_interest]).
placeholder_text(book_discussion_interest, s2, llm_interest_question).
next(book_discussion_interest, s2, "success", s2_toe).
next(book_discussion_interest, s2, "fail", s3f).

move(book_discussion_interest, s2_toe, say).
leds(book_discussion_interest, s2_toe, direct, ["RightFootLeds"], ["green"]).
moveConfig(book_discussion_interest, s2_toe, [eventListener=['true'='RightBumperPressed']]).
next(book_discussion_interest, s2_toe, "true", s3).

move(book_discussion_interest, s3, say).
text(book_discussion_interest, s3, "Wat goed om te weten joh.").
leds(book_discussion_interest, s3, reset).
next(book_discussion_interest, s3, "true", s4).

move(book_discussion_interest, s3f, say).
text(book_discussion_interest, s3f, "Oke!").
next(book_discussion_interest, s3, "true", s4).

move(book_discussion_interest, s4, say).
text(book_discussion_interest, s4, "En wat betreft het boek. Mag je weer mijn teen drukken als je klaar bent met vertellen.").
next(book_discussion_interest, s4, "true", s5).

move(book_discussion_interest, s5, question).
moveConfig(book_discussion_interest, s5, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_discussion_content_1]).
placeholder_text(book_discussion_interest, s5, llm_content_question_1).
next(book_discussion_interest, s5, "success", s6).
next(book_discussion_interest, s5, "fail", s6).

move(book_discussion_interest, s6, say).
leds(book_discussion_interest, s6, direct, ["RightFootLeds"], ["green"]).
moveConfig(book_discussion_interest, s6, [eventListener=['true'='RightBumperPressed']]).
next(book_discussion_interest,  s6, "true",  s6_c).

move(book_discussion_interest, s6_c, continuator).
next(book_discussion_interest, s6_c, [[umVariable=child_book_discussion_content_1 , filter=green, values=["weet ik niet", "ik weet het niet", "ik weet niet", "weet it het niet", "geen idee", "weet ik echt niet", "dat weet ik niet", "ik ben niet zeker", "ik ben er niet zeker van", "weet ik niet zeker", "geen flauw idee", "ik heb geen idee", "geen benul", "weet het niet precies", "ik weet het echt niet"]]], s6y_dontknow).
next(book_discussion_interest, s6_c, "true", s6a). % default fallback

move(book_discussion_interest, s6y_dontknow, say).
leds(book_discussion_interest, s6y_dontknow, reset).
text(book_discussion_interest, s6y_dontknow, "Oke.").

move(book_discussion_interest, s6a, say).
text(book_discussion_interest, s6a, "Bizar!").
leds(book_discussion_interest, s6a, reset).
next(book_discussion_interest, s6a, "true", s7).

move(book_discussion_interest, s7, say).
placeholder_text(book_discussion_interest, s7, llm_content_question_1_follow_up).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Interest Humor		   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(book_discussion_humor, [type=placeholder]).

move(book_discussion_humor, s1, say).
text(book_discussion_humor, s1, "Weetje wat me ook opviel.").
next(book_discussion_humor, s1, "true", s2).

move(book_discussion_humor, s2, say).
placeholder_text(book_discussion_humor, s2, llm_humor_observation).
next(book_discussion_humor, s2, "true", s3).

move(book_discussion_humor, s3, say).
text(book_discussion_humor, s3, "Dat doet me denken aan een flauwe grap die ik vorige week hoorde.").
next(book_discussion_humor, s3, "true", s4).

move(book_discussion_humor, s4, say).
placeholder_text(book_discussion_humor, s4, llm_humor_oneliner).
next(book_discussion_humor, s4, "true", s5).

move(book_discussion_humor, s5, say).
audio(book_discussion_humor, s5, file, "resources/sounds/badum_tss.wav").
next(book_discussion_humor, s5, "true", s6).

move(book_discussion_humor, s6, say).
text(book_discussion_humor, s6, "Flauw hè. Maar nog even over het boek").
next(book_discussion_humor, s6, "true", s7_0).

move(book_discussion_humor, s7_0, say).
text(book_discussion_humor, s7_0, "Ik ga nog iets vragen, en druk op mijn teen als je klaar bent met vertellen.").
next(book_discussion_humor, s7_0, "true", s7).

move(book_discussion_humor, s7, question).
moveConfig(book_discussion_humor, s7, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=child_book_discussion_content_2]).
placeholder_text(book_discussion_humor, s7, llm_content_question_2).
next(book_discussion_humor, s7, "success", s8toe).
next(book_discussion_humor, s7, "fail", s8toe).

move(book_discussion_humor, s8toe, say).
leds(book_discussion_humor, s8toe, direct, ["RightFootLeds"], ["green"]).
moveConfig(book_discussion_humor, s8toe, [eventListener=['true'='RightBumperPressed']]).
next(book_discussion_humor, s8toe, "true", s8_c).

move(book_discussion_humor, s8_c, continuator).
next(book_discussion_humor, s8_c, [[umVariable=child_book_discussion_content_2 , filter=green, values=["weet ik niet", "ik weet het niet", "ik weet niet", "weet it het niet", "geen idee", "weet ik echt niet", "dat weet ik niet", "ik ben niet zeker", "ik ben er niet zeker van", "weet ik niet zeker", "geen flauw idee", "ik heb geen idee", "geen benul", "weet het niet precies", "ik weet het echt niet"]]], s6_dontknow). % filter=green means match. filter=red means anything but
next(book_discussion_humor, s8_c, "true", s8a). % default fallback

move(book_discussion_humor, s6_dontknow, say).
leds(book_discussion_humor, s6_dontknow, reset).
text(book_discussion_humor, s6_dontknow, "Helemaal goed.").

move(book_discussion_humor, s8a, say).
text(book_discussion_humor, s8a, "Bizar!").
leds(book_discussion_humor, s8a, reset).
next(book_discussion_humor, s8a, "true", s9).

move(book_discussion_humor, s9, say).
placeholder_text(book_discussion_humor, s9, llm_content_question_2_follow_up). 

