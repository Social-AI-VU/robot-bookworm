%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%        Transition to Book Discussion: reading progress and check in on the bookmark       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(transition_books, [type=book, function=books]).
move(transition_books, s1, say).
text(transition_books, s1, "Vorige keer hebben we samen een speciale nieuwe boekenlegger gemaakt.").
next(transition_books, s1, "true", s2).

move(transition_books, s2, question).
moveConfig(transition_books, s2, [type=yesno, context='answer_yesno']).
text(transition_books, s2, "Heb je hem nog steeds in je boek zitten?").
next(transition_books, s2, 'answer_yes', s3).
next(transition_books, s2, 'answer_no', s4).
next(transition_books, s2, 'answer_dontknow', s4).
next(transition_books, s2, 'fail', s4).

move(transition_books, s3, say).
text(transition_books, s3, "Dat is geweldig! Het is altijd handig om hulpmiddelen zoals een boekenlegger te gebruiken.").
next(transition_books, s3, "true", s5).

move(transition_books, s4, say).
text(transition_books, s4, "Geen zorgen, soms is het makkelijker om gewoon door te lezen zonder afleiding.").
next(transition_books, s4, "true", s5).

move(transition_books, s5, say).
text(transition_books, s5, "Ik heb een leuke grap over boekenleggers voor je!").
next(transition_books, s5, "true", s6).

move(transition_books, s6, question).
moveConfig(transition_books, s6, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(transition_books, s6, "Wist je dat boekenleggers heel slecht zijn in verstoppertje spelen?").
next(transition_books, s6, "success", s7).
next(transition_books, s6, "fail", s7).

move(transition_books, s7, say).
text(transition_books, s7, "Dat komt omdat ze altijd tussen de bladzijden verstopt zitten, maar je kunt ze altijd aan het topje zien!").


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                       Ask is the bookmark came handy                         %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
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