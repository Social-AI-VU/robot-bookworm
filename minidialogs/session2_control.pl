minidialog(book_presentation_control, [type=book, function=presentation]).
move(book_presentation_control, s1, say).
text(book_presentation_control,  s1, "He %first_name%, ik heb een boek voor je meegebracht.").
next(book_presentation_control,  s1, "true",  s2).

move(book_presentation_control, s2, say).
text(book_presentation_control,  s2, "Het boek is %assigned_book%").
next(book_presentation_control,  s2, "true",  s3).

move(book_presentation_control, s3, say).
text(book_presentation_control,  s3, "Ik hoop dat je het leuk vindt!").