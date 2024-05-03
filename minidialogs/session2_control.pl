minidialog(book_presentation, [type=book, function=presentation]).
move(book_presentation, s1, say).
text(book_presentation,  s1, "He %first_name%, ik heb een boek voor je meegebracht.").
next(book_presentation,  s1, "true",  s2).

move(book_presentation, s2, say).
text(book_presentation,  s2, "Het boek is %assigned_book%").
next(book_presentation,  s2, "true",  s3).

move(book_presentation, s3, say).
text(book_presentation,  s3, "Ik hoop dat je het leuk vindt!").