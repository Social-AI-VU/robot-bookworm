%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 3: book opinion                                    %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(book_opinion, [type=book, function=opinion]).
move(book_opinion, s1, say).
text(book_opinion, s1, "Laten we nu verder gaan en praten over het boek!").
next(book_opinion, s1, "true", s11).

move(book_opinion, s11, question).
moveConfig(book_opinion, s11, [type=yesno, context='answer_yesno']).
text(book_opinion, s11, "Mag ik beginnen door te vertellen wat ik van jou boek vond?").
next(book_opinion, s11, 'answer_yes', s12).
next(book_opinion, s11, 'answer_no', s12_no).
next(book_opinion, s11, 'answer_dontknow', s12_no).
next(book_opinion, s11, 'fail', s12_no).

move(book_opinion, s12, say).
%TODO: replace the following text with LLM genrated Opinion
text(book_opinion, s12, "Ik vond het boek erg leuk omdat het vol humor zit en het verhaal al spannend is vanaf het begin.").
next(book_opinion, s12, "true", s13).

move(book_opinion, s12_no, say).
text(book_opinion, s12_no, "Geen probleem, ik hoor graag eerst jouw gedachten! Wat vond je van het boek?").
next(book_opinion, s12_no, "true", s13).

move(book_opinion, s13, question).
moveConfig(book_opinion, s13, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(book_opinion, s13, "En jij, wat vond jij ervan? Was er een deel dat je bijzonder interessant vond?").
next(book_opinion, s13, "success", s14).
next(book_opinion, s13, "fail", s14).

move(book_opinion, s14, say).
text(book_opinion, s14, "Interessant! Waarom vond je dat deel van het boek aansprekend?").
next(book_opinion, s14, "true", s15).

move(book_opinion, s15, say).
text(book_opinion, s15, "Dank je wel voor het delen! Ik vind het echt leuk om te horen wat jou aantrekt in dit boek.").
