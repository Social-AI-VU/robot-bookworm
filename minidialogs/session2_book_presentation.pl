%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 2: co-reading	from the beginning of the book       %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Once the selected book is presented and handed, the robot invites the child to read a section aloud.
minidialog(book_presentation, [type=placeholder, function=presentation]).
move(book_presentation, s1, say).
text(book_presentation,  s1, "He %first_name%, ik heb dus hard gezocht afgelopen week om speciaal voor jou een boek te kiezehn.").
next(book_presentation,  s1, "true",  s2).

move(book_presentation, s2, say).
text(book_presentation,  s2, "Ik heb mijn boekenkast flink doorgespit en gekeken wat er allemaal stond en welk boek daarvan goed bij jou zou kunnen passen.").
next(book_presentation,  s2, "true",  s3).

move(book_presentation, s3, say).
text(book_presentation,  s3, "Nou ik denk dat ik er wel eentje gevonden heb hoor. Ik heb het boek zelf bekeken, doorgebladerd en bedacht: wat zou %first_name% er van vinden?").
next(book_presentation,  s3, "true",  s4).

move(book_presentation, s4, say).
text(book_presentation,  s4, "Ik dacht dan aan wat je vorige keer tijdens ons gesprekje hebt verteld.").
next(book_presentation,  s4, "true",  s5).

move(book_presentation, s5, say).
text(book_presentation,  s5, "Ik weet nog goed dat je zei dat je houdt van %interest_hobbies% , dat je liever een %book_type% boek leest en het coole verhaal dat je bedacht over %book_subject% en %book_place% heb ik ook meegenomen. Daarnaast weet ik nog wat je lievelingsboek was. Ik dacht bij het boek dat ik vond: dit is top! dit kan zo maar eens echt goed bij %first_name% passen").
next(book_presentation,  s5, "true",  s6).
move(book_presentation, s6, say).
text(book_presentation,  s6, "Het boek is: %assigned_book%").
next(book_presentation,  s6, "true",  s7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%% templated variabelen. %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(book_presentation, s7, text).
placeholder_text(book_presentation, s7, why_assigned).
next(book_presentation,  s7, "true",  s8).

move(book_presentation, s8, say).
text(book_presentation,  s8, "Natuurlijk kan niet alles in 1 boek zitten. Toch denk ik dat het echt wat voor je is.").
next(book_presentation,  s8, "true",  s9).

move(book_presentation, s9, question).
moveConfig(book_presentation, s9, [type=yesno, context='answer_yesno', umVariable = already_known]).
text(book_presentation,  s9, "Ken jij dit boek al?").
next(book_presentation, s9, "answer_yes", s10yes).
next(book_presentation, s9, "answer_no", s10no).
next(book_presentation, s9, "answer_dontknow", s10dontknow).
next(book_presentation, s9, "fail", s10dontknow).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% s10 Already read %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(book_presentation, s10yes, question).
moveConfig(book_presentation, s10yes, [type=yesno, context='answer_yesno', umVariable=already_read]).
text(book_presentation,  s10yes, "Oh kijk eens aan! Leuk! Heb jij het boek toevallig al een keer gelezen?").
next(book_presentation, s10yes, "answer_yes", s11readyes).
next(book_presentation, s10yes, "answer_no", s11readno).
next(book_presentation, s10yes, "answer_dontknow", s11readdontknow).
next(book_presentation, s10yes, "fail", s11readdontknow).

move(book_presentation, s11readyes, say).
text(book_presentation,  s11readyes, "Oh wat goed zeg! Weet je, het kan dus hartstikke leuk zijn om een boek nog een keer te leezen: je ontdenkt dan vaak allemaal nieuwe dingen in het boek.").
next(book_presentation, s11readyes, "true", s12readyes).

move(book_presentation, s12readyes, say).
text(book_presentation,  s12readyes, "Of bijvoorbeeld omdat het al een tijdje geleden is kan het een beetje voelen als thuiskomen bij een oude vriend. Ik ben erg benieuwd naar hoe jij het vindt om het nog een keer te leezun!").
next(book_presentation, s12readyes, "true", s11).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% s10 Not read %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(book_presentation, s10no, say).
text(book_presentation,  s10no, "Oh kijk eens aan! Leuk! Dan heb je iets nieuws om te lezen! Ik ben erg benieuwd naar wat jij er van vindt").
next(book_presentation, s10no, "true", s11).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% s10 dont know %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

move(book_presentation, s10dontknow, say).
text(book_presentation,  s10dontknow, "Ik ben erg benieuwd of je het leuk vindt!").
next(book_presentation, s10dontknow, "true", s11).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Misschien %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


minidialog(book_presentation, [type=book, function=presentation]).
move(book_presentation, s1, say).
text(book_presentation,  s1, "He %first_name%, ik heb een boek voor je meegebracht.").
next(book_presentation,  s1, "true",  s2).

move(book_presentation, s2, say).
text(book_presentation,  s2, "Het boek is %assigned_book%").
next(book_presentation,  s2, "true",  s3).

move(book_presentation, s3, say).
text(book_presentation,  s3, "Ik hoop dat je het leuk vindt!").
next(book_presentation,  s3, "true",  s4).

move(book_presentation, s4, say).
text(book_presentation, s4, "End chat, transition to other reading strategies.").
 