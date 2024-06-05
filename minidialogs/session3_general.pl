%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	   Session 3: Shared general minidialogs           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Greeting			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(greeting_3, [type=functional, function=greeting]).
move(greeting_3, s1, say).
text(greeting_3, s1, "Hallo %first_name% ! Hier komt onze geheime begroeting.").
next(greeting_3, s1, "true", s2).

move(greeting_3, s2, say).
audio(greeting_3, s2, id, handshake_sound).
anim(greeting_3, s2, id, handshake_motion).
next(greeting_3, s2, "true", s3).

move(greeting_3, s3, say).
text(greeting_3, s3, "Leuk je weer te zien!").
next(greeting_3, s3, "true", s4).

move(greeting_3, s4, say).
text(greeting_3, s4, "Ik heb veel zin in ons gesprek. We hebben veel te bespreken, laten we lekker beginnen!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          General book discussion	   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(book_discussion_intro, [type=book, function=books]).
move(book_discussion_intro, s1, say).
text(book_discussion_intro, s1, "Vorige keer heb je een boek en een speciale boekenlegger gekregen.").
next(book_discussion_intro, s1, "true", s2).

move(book_discussion_intro, s2, question).
moveConfig(book_discussion_intro, s2, [type=yesno, context='answer_yesno']).
text(book_discussion_intro, s2, "Heb je het nog steeds in je boek zitten?").
next(book_discussion_intro, s2, 'answer_yes', s3y).
next(book_discussion_intro, s2, 'answer_no', s3n).
next(book_discussion_intro, s2, 'answer_dontknow', s3n).
next(book_discussion_intro, s2, 'fail', s4).

move(book_discussion_intro, s3y, say).
text(book_discussion_intro, s3y, "Dat is geweldig! Het is altijd handig om hulpmiddelen zoals een boekenlegger te gebruiken.").
next(book_discussion_intro, s3y, "true", s4).

move(book_discussion_intro, s3n, say).
text(book_discussion_intro, s3n, "Geen zorgen, soms is het makkelijker om gewoon door te lezen zonder afleiding.").
next(book_discussion_intro, s3n, "true", s4).

move(book_discussion_intro, s4, say).
text(book_discussion_intro, s4, "Ik heb een leuke grap over boekenleggers voor je!").
next(book_discussion_intro, s4, "true", s5).

move(book_discussion_intro, s5, say).
text(book_discussion_intro, s5, "Wist je dat boekenleggers heel slecht zijn in verstoppertje spelen? \pau=400\ ").
next(book_discussion_intro, s5, "true", s6).

move(book_discussion_intro, s6, say).
text(book_discussion_intro, s6, "Dat komt omdat ze altijd tussen de bladzijden verstopt zitten, maar je kunt ze altijd aan het topje zien! \pau=400\ ").
next(book_discussion_intro, s6, "true", s7).

move(book_discussion_intro, s7, say).
text(book_discussion_intro, s7, "Soms vind ik mezelf zo grappig.").
next(book_discussion_intro, s7, "true", s8).

move(book_discussion_intro, s8, say).
text(book_discussion_intro, s8, "Laten we het maar over het boek hebben, voordat ik explodeer van de humor.").
next(book_discussion_intro, s8, "true", s9).

move(book_discussion_intro, s9, say).
text(book_discussion_intro, s9, "Ik ben echt benieuwd naar jouw lees ervaaring!").
next(book_discussion_intro, s9, "true", s10).

move(book_discussion_intro, s10, question).
moveConfig(book_discussion_intro, s10, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_progress_text]).
text(book_discussion_intro, s10, "Hoe gaat het met het lezen van ons boek?").
next(book_discussion_intro, s10, "success", s11).
next(book_discussion_intro, s10, "fail", s11).

move(book_discussion_intro, s11, say).
text(book_discussion_intro, s11, "Bedankt voor het delen! Dat is heel nuttig om te weten, want ik probeer altijd van alles te leren, en te verbeteren.").

 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Goodbye       			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(goodbye_3, [type=functional, function=greeting]).
move(goodbye_3, s1, say).
text(goodbye_3, s1, "Zo dat was het weer voor vandaag %first_name%!").
next(goodbye_3, s1, "true", s2).

move(goodbye_3, s2, say).
text(goodbye_3, s2, "De volgende keer is alweer de laatste keer.").
next(goodbye_3, s2, "true", s3).

move(goodbye_3, s3, say).
text(goodbye_3, s3, "Vergeet dan niet je boek weer in te leveren.").
next(goodbye_3, s3, "true", s4).

move(goodbye_3, s4, say).
text(goodbye_3, s4, "Maar vor nu, lees lekker door.").
next(goodbye_3, s4, "true", s5).

move(goodbye_3, s5, say).
text(goodbye_3, s5, "en gebruik mijn leestip.").
next(goodbye_3, s5, "true", s6).

move(goodbye_3, s6, say).
text(goodbye_3, s6, "Tot de volgende keer! Doei doei.").
next(goodbye_3, s6, "true", s7).

move(goodbye_3, s7, say).
audio(goodbye_3, s7, id, handshake_sound).
anim(goodbye_3, s7, id, handshake_motion).
