%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 3: overall structure                               %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Initial Greeting and Check-In

% Transition to Book Discussion

% Reading progress monitoring

% Boekenlegger check-in

% Book opinion

% Active Reading

% LLM Observation-Interest

% LLM Observation-Humor

% Conclusion

minidialog(book_discussions, [type=book, function=chat]).
% Initial Greeting and Check-In
move(book_discussions, s1, say).
text(book_discussions, s1, "Hallo! Fijn om je weer te zien. Ik heb naar ons gesprek uitgekeken. Hoe is je dag tot nu toe?").
next(book_discussions, s1, "true", s2).

move(book_discussions, s2, question).
moveConfig(book_discussions, s2, [type=openend, context='answer_open']).
text(book_discussions, s2, "Kan je me iets leuks vertellen dat vandaag gebeurd is?").
next(book_discussions, s2, "true", s3).

move(book_discussions, s3, say).
text(book_discussions, s3, "Dat klinkt interessant! Het lijkt erop dat je een plezierige dag hebt gehad.").
next(book_discussions, s3, "true", s4).

% Transition to Book Discussion
move(book_discussions, s4, say).
text(book_discussions, s4, "Laten we het nu over het boek hebben. Ik ben echt benieuwd naar je leeservaring!").
next(book_discussions, s4, "true", s5).

% Reading progress
move(book_discussions, s5, question).
moveConfig(book_discussions, s5, [type=openend, context='answer_open']).
text(book_discussions, s5, "Hoe gaat het lezen, vind je het boek leuk?").
% TODO: How to implement DF intent detection. We want to know if the child says he is finished with the book.

move(book_discussions, s6, question).
moveConfig(book_discussions, s6, [type=yesno, context='answer_yesno']).
text(book_discussions, s6, "Heb je jouw speciale nieuwe boekenlegger nog steeds in je boek zitten?").
next(book_discussions, s6, 'answer_yes', s7y).
next(book_discussions, s6, 'answer_no', s7n).
next(book_discussions, s6, 'answer_dontknow', s7n).
next(book_discussions, s6, 'fail', s7n).

move(book_discussions, s7y, say).
text(book_discussions, s7y, "Dat is geweldig! Het is altijd handig om hulpmiddelen zoals een boekenlegger te gebruiken.").
next(book_discussions, s7y, "true", s8).

move(book_discussions, s7n, say).
text(book_discussions, s7n, "Geen zorgen, soms is het makkelijker om gewoon door te lezen zonder afleiding.").
next(book_discussions, s7n, "true", s8).

%move(book_discussions, s8, question).
%moveConfig(book_discussions, s8, [type=yesno, context='answer_yesno']).
%text(book_discussions, s8, "Vond je de tips op de boekenlegger nuttig?").
%next(book_discussions, s8, 'answer_yes', s9y).
%next(book_discussions, s8, 'answer_no', s9n).
%next(book_discussions, s8, 'answer_dontknow', s9n).
%next(book_discussions, s8, 'fail', s9n).
%
%move(book_discussions, s9y, say).
%text(book_discussions, s9y, "Fijn om te horen dat ze nuttig waren! Goede tips kunnen echt helpen om het lezen leuker en interessanter te maken.").
%next(book_discussions, s9y, "true", s10).
%
%move(book_discussions, s9n, say).
%text(book_discussions, s9n, "Dat is jammer. Misschien kunnen we kijken of er andere manieren zijn die je kunnen helpen bij het lezen.").
%next(book_discussions, s9n, "true", s10).
%


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Block opinion
move(book_discussions, s10, say).
text(book_discussions, s10, "Laten we nu verder gaan en praten over het boek!").
next(book_discussions, s10, "true", s11).

move(book_discussions, s11, question).
moveConfig(book_discussions, s11, [type=yesno, context='answer_yesno']).
text(book_discussions, s11, "Mag ik beginnen door te vertellen wat ik van jou boek vond?").
next(book_discussions, s11, 'answer_yes', s12).
next(book_discussions, s11, 'answer_no', s12_no).
next(book_discussions, s11, 'answer_dontknow', s12_no).
next(book_discussions, s11, 'fail', s12_no).

move(book_discussions, s12, say).
%TODO: replace the following text with LLM genrated Opinion
text(book_discussions, s12, "Ik vond het boek erg leuk omdat het vol humor zit en het verhaal al spannend is vanaf het begin.").
next(book_discussions, s12, "true", s13).

move(book_discussions, s12_no, say).
text(book_discussions, s12_no, "Geen probleem, ik hoor graag eerst jouw gedachten! Wat vond je van het boek?").
next(book_discussions, s12_no, "true", s13).

move(book_discussions, s13, question).
moveConfig(book_discussions, s13, [type=openend, context='answer_open']).
text(book_discussions, s13, "En jij, wat vond jij ervan? Was er een deel dat je bijzonder interessant vond?").
next(book_discussions, s13, "true", s14).

move(book_discussions, s14, say).
text(book_discussions, s14, "Interessant! Waarom vond je dat deel van het boek aansprekend?").
next(book_discussions, s14, "true", s15).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Block Active Reading Enhancement
move(book_discussions, s16, question).
moveConfig(book_discussions, s16, [type=yesno, context='answer_yesno']).
text(book_discussions, s16, "Heb je tijdens het lezen iets opgemerkt dat verband hield met dingen die je leuk vindt of interessant vindt?").
next(book_discussions, s16, 'answer_yes', s17).
next(book_discussions, s16, 'answer_no', s17_no).
next(book_discussions, s16, 'answer_dontknow', s17_no).
next(book_discussions, s16, 'fail', s17_no).

move(book_discussions, s17, say).
text(book_discussions, s17, "Dat is echt boeiend! Het is altijd speciaal als een boek iets persoonlijks raakt. Kun je meer vertellen over wat dat voor jou betekende?").
next(book_discussions, s17, "true", s18).

move(book_discussions, s16_no, say).
text(book_discussions, s16_no, "Dat is prima. Soms zie je misschien niet meteen iets dat je aanspreekt of dat meteen klikt.").

next(book_discussions, s16_no, "true", s16_no_1).


move(book_discussions, s16_no_1, question).
moveConfig(book_discussions, s16_no_1, [type=openend, context='answer_open']).
text(book_discussions, s16_no_1, "Kan je me iets leuks vertellen dat vandaag gebeurd is?").
next(book_discussions, s16_no_1, "true", s16).

move(book_discussions, s16_no_2, question).
text(book_discussions, s16_no_2, "Denk eens na over je hobby's of activiteiten die je leuk vindt. Was er iets in het boek, zoals een personage of gebeurtenis, dat je deed denken aan deze dingen").
%Bijvoorbeeld, iets grappigs dat een personage deed of iets spannends dat gebeurde. Kan je zo iets bedenken?").
next(book_discussions, s16_no_2, "true", s17).

move(book_discussions, s17, say).
text(book_discussions, s17, "Bedankt voor het delen! Het is leuk als iets in het boek je aanspreekt. Wat betekende dat voor jou?").
next(book_discussions, s17, "true").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  LLM Block  Observation-Interest:

%observation_interest_1 (LLM)     - make the connection between Interest1 of the child and the book 
%question_interest_1    (LLM)     - "why do you find Interest1 zo leuk?"
%response_interest_1    (static)  - "this is interesting to know"
%question_content_1     (LLM)     - "question about the book content connected to I1
%response_question_1    (LLM)     - some natural response to it
% The robot will make a book related observation. Such observation connects between child's interests and book's content.
% "Interest" includes hobbies, animals, sports, other interests (e.g stars, rear insects ;) etc)
% "If I remember correctly, you really like horses. And in the story there is a horse which  ..."
% Observation_interest is generated by LLM.
% And observation is followed by question about this interest. For example.
%"Actually, I am wondering - what do you like about horses so much?" . The intention is to make the child comfortable answering questions.
% Next comes a question connecting the book and the interest. 
% LLM should generate/return both the question and a fitting response. Such response needs to be generically applicable, agnostic to what child replies.


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% LLM Block Humor:

% This time we spice with humor and Leo also makes a joke based on child's interest2/book. 
% Then the robot asks a book-content question, ideally also related to interest2.
% observation_interest_2 (LLM) - make the connection between Interest1 of the child and the book 
% humor_2                (LLM) - humor for I2
% question_content_2     (LLM) - "question about the book content connected to I1
% response_question_2    (LLM) - some natural response to it

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% LLM Block Interest 3?

move(book_discussions, s2, say).
text(book_discussions, s2, "End chat.").
 
 
% Conclusion
 