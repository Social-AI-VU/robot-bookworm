%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	     Session 4: General minidialogs	           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Greeting			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(greeting_4, [type=functional, function=greeting]).

move(greeting_4, s1, say).
text(greeting_4, s1, "Hallo %first_name%! Wat fijn om je weer te zien.").
next(greeting_4, s1, "true", s2).

move(greeting_4, s2, say).
audio(greeting_4, s2, id, handshake_sound).
anim(greeting_4, s2, id, handshake_motion).
next(greeting_4, s2, "true", s3).

move(greeting_4, s3, say).
text(greeting_4, s3, "Vandaag is een bijzondere dag, want dit is ons laatste boekgesprek.").
next(greeting_4, s3, "true", s4).

move(greeting_4, s4, question).
moveConfig(greeting_4, s4, [type=yesno, context='answer_yesno']).
text(greeting_4, s4, "Heb je er nog zin in?").
next(greeting_4, s4, "answer_yes", s5ja).
next(greeting_4, s4, "answer_no", s5nee).
next(greeting_4, s4, "answer_dontknow", s5nee).
next(greeting_4, s4, "fail", s6nee).

move(greeting_4, s5ja, say).
text(greeting_4, s5ja, "Gelukkig! Ik ook!").
next(greeting_4, s5ja, "true", s6).

move(greeting_4, s5nee, say).
text(greeting_4, s5nee, "Oh, dat is jammer!").
next(greeting_4, s5nee, "true", s5nee2).

move(greeting_4, s5nee2, say).
text(greeting_4, s5nee2, "Het gesprekje zal niet zo lang duren.").
next(greeting_4, s5nee2, "true", s6).

move(greeting_4, s6, continuator).
next(greeting_4, s6, [[umVariable=book_finished, filter=green, values=["Yes"]]], s6finished).
next(greeting_4, s6, [[umVariable=book_finished, filter=green, values=["No"]]], s6inprogress).
next(greeting_4, s6, "true", s6inprogress). % default fallback

move(greeting_4, s6inprogress, question).
moveConfig(greeting_4, s6inprogress, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_progress_text_4]).
text(greeting_4, s6inprogress, "En hoe ging met het lezen van het boek afgelopen week?").
next(greeting_4, s6inprogress, "success", s7inprogress).
next(greeting_4, s6inprogress, "fail", s7inprogress).

move(greeting_4, s7inprogress, say).
text(greeting_4, s7inprogress, "Wat ben je goed bezig!").

move(greeting_4, s6finished, question).
moveConfig(greeting_4, s6finished, [type=yesno, context='answer_yesno']).
text(greeting_4, s6finished, "Klopt het dat je het boek al uit hebt?").
next(greeting_4, s6finished, "answer_yes", s7finished_yes).
next(greeting_4, s6finished, "answer_no", s7finished_no).
next(greeting_4, s6finished, "answer_dontknow", s7finished_no).
next(greeting_4, s6finished, "fail", s7finished_yes).

move(greeting_4, s7finished_yes, say).
text(greeting_4, s7finished_yes, "Dat is geweldig! Wat knap van je.").

move(greeting_4, s7finished_no, say).
text(greeting_4, s7finished_no, "Oeps, dan ben ik in de war. Je hoeft het niet al uit te hebben hoor. Geen probleem.").
next(greeting_4, s7finished_no, "true", s8finished_no).

move(greeting_4, s8finished_no, question).
moveConfig(greeting_4, s8finished_no, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=reading_progress_text_4]).
text(greeting_4, s8finished_no, "Hoe ging het lezen sinds onze laatste gesprekje?").
next(greeting_4, s8finished_no, "success", s9finished_no).
next(greeting_4, s8finished_no, "fail", s9finished_no).

move(greeting_4, s9finished_no, say).
text(greeting_4, s9finished_no, "Wat ben je goed bezig!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	 	Summer reading plans		   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(summer_plans, [type=book, function=chat]).

move(summer_plans, s1, say).
text(summer_plans, s1, "Zeg %first_name%, de zomervakantie komt er bijna aan.").
next(summer_plans, s1, "true", s2).

move(summer_plans, s2, say).
text(summer_plans, s2, "Het is altijd een fijne tijd om lekker te lezen.").
next(summer_plans, s2, "true", s3).

move(summer_plans, s3, say).
text(summer_plans, s3, "Met een koud glas limonade, in het gras, onder een mooie boom.").
next(summer_plans, s3, "true", s4).

move(summer_plans, s4, question).
moveConfig(summer_plans, s4, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(summer_plans, s4, "Wat zijn jouw vakantieplannen deze zomer?").
next(summer_plans, s4, "success", s5).
next(summer_plans, s4, "fail", s5).

move(summer_plans, s5, say).
text(summer_plans, s5, "Bizar!").
next(summer_plans, s5, "true", s6).

move(summer_plans, s6, question).
moveConfig(summer_plans, s6, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=participant_summer_reading_plans]).
text(summer_plans, s6, "En wat ben je van plan te lezen tijdens de zomer?").
next(summer_plans, s6, "success", s7).
next(summer_plans, s6, "fail", s7).

move(summer_plans, s7, say).
text(summer_plans, s7, "Bedankt voor het delen!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	     Future reading recommendation		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(reading_recommendation, [type=book, function=chat]).
move(reading_recommendation, s1, say).
text(reading_recommendation, s1, "Je zal wel nieuwsgierig zijn wat er onder het rode doek ligt.").
next(reading_recommendation, s1, "true", s2).

move(reading_recommendation, s2, say).
text(reading_recommendation, s2, "Nog een kleinigheidje van mij.").
next(reading_recommendation, s2, "true", s3).

move(reading_recommendation, s3, say).
text(reading_recommendation, s3, "Je mag nu eindelijk het rode doek er vanaf halen.").
next(reading_recommendation, s3, "true", s4).
 
move(reading_recommendation, s4, say).
audio(reading_recommendation, s4, file, "resources/sounds/drum_roll.wav").
next(reading_recommendation, s4, "true",  s5).

move(reading_recommendation, s5, say).
text(reading_recommendation, s5, "Als alles goed is gegaan, heb je een foto van mij gekregen en een lijst met boeken die ik speciaal voor jou heb uitgekozen.").
next(reading_recommendation, s5, "true", s6).

move(reading_recommendation, s6, say).
text(reading_recommendation, s6, "Deze mag je mee naar huis nemen.").
next(reading_recommendation, s6, "true", s7).

move(reading_recommendation, s7, say).
text(reading_recommendation, s7, "Wist je dat je deze boeken allemaal in de bibliotheek kan vinden.").
next(reading_recommendation, s7, "true", s8).

move(reading_recommendation, s8, say).
text(reading_recommendation, s8, "Daar kun je ook %assigned_book% vinden.").
next(reading_recommendation, s8, "true", s9).

move(reading_recommendation, s9, continuator).
next(reading_recommendation, s9, [[umVariable=book_finished, filter=green, values=["Yes"]]], s9finished).
next(reading_recommendation, s9, [[umVariable=book_finished, filter=green, values=["No"]]], s9inprogress).
next(reading_recommendation, s9, "true", s9finished). % default fallback

move(reading_recommendation, s9finished, say).
text(reading_recommendation, s9finished, "Mocht je die nog een keer willen lezen.").
next(reading_recommendation, s9finished, "true", s10).

move(reading_recommendation, s9inprogress, say).
text(reading_recommendation, s9inprogress, "Mocht je die nog verder willen lezen.").
next(reading_recommendation, s9inprogress, "true", s10).

move(reading_recommendation, s10, say).
text(reading_recommendation, s10, " Ik hoop dat je een bezoekje gaat brengen aan de bibliotheek en daar nog veel andere geweldige boeken zult vinden.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	     		Goodbye				   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(goodbye_4, [type=functional, function=greeting]).
move(goodbye_4, s1, say).
text(goodbye_4, s1, "En nu is het echt tijd om afscheid te nemen. Onze boekgesprekken zijn voor dit jaar voorbij. Maar wie weet, misschien zien we elkaar weer. Dat zou ik heel leuk vinden!").
next(goodbye_4, s1, "true", s2).

move(goodbye_4, s2, question).
moveConfig(goodbye_4, s2, [type=yesno, context='answer_yesno', umVariable=participant_enjoyed_conversations]).
text(goodbye_4, s2, "Vond jij onze gesprekken ook leuk?").
next(goodbye_4, s2, "answer_yes", s3y).
next(goodbye_4, s2, "answer_no", s3n).
next(goodbye_4, s2, "answer_dontknow", s3y).
next(goodbye_4, s2, "fail", s3y).

move(goodbye_4, s3y, question).
moveConfig(goodbye_4, s3y, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=participant_summer_reading_plans]).
text(goodbye_4, s3y, "En wat vond je het leukste?").
next(goodbye_4, s3y, "success", s4y).
next(goodbye_4, s3y, "fail", s4f).

move(goodbye_4, s4y, say).
text(goodbye_4, s4y, "Bizar! Wat leuk om te horen").
next(goodbye_4, s4y, "true", s5).

move(goodbye_4, s3n, question).
moveConfig(goodbye_4, s3n, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=participant_summer_reading_plans]).
text(goodbye_4, s3n, "Sorry dat je het niet zo leuk vond. Gaat wil ik dat verbeteren. Wat kan dan beter, volgens jou?").
next(summergoodbye_4_plans, s3n, "success", s4n).
next(goodbye_4, s3n, "fail", s4f).

move(goodbye_4, s4n, say).
text(goodbye_4, s4n, "Bedankt voor de tip!").
next(goodbye_4, s4n, "true", s5).

move(goodbye_4, s4f, say).
text(goodbye_4, s4f, "Oke").
next(goodbye_4, s4f, "true", s5).

move(goodbye_4, s5, say).
text(goodbye_4, s5, "Hier komt onze geheime begroeting nog één keer en voor de laatste keer.").
next(goodbye_4, s5, "true", s6).

move(goodbye_4, s6, say).
audio(goodbye_4, s6, id, handshake_sound).
anim(goodbye_4, s6, id, handshake_motion).
next(goodbye_4, s6, "true", s7).

move(goodbye_4, s7, say).
text(goodbye_4, s7, "Bedankt and tot ziens, lieve %first_name%.").
