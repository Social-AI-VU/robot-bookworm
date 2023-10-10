%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Classwide/Plenary activity for project kickoff during Kinderboekenweek for project%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(bookworm_class_5_elm2, [type=classwide, function=greeting]).
move(bookworm_class_5_elm2, s1, say).
text(bookworm_class_5_elm2, s1, "Hallo liefe groep %group_level%! Wat leuk dat ik jullie vandaag mag ontmoeten!").
anim(bookworm_class_5_elm2, s1, file, 'resources/gestures/wave1.json').
next(bookworm_class_5_elm2, s1, "true",  s3).

move(bookworm_class_5_elm2, s3, say).
text(bookworm_class_5_elm2, s3, "Vorig jaar hebben jullie me waarschijnlijk naar de groepen van de oudere kinderen zien gaan! Misschien dachten jullie toen: wanneer komt hij naar onze groep?").
next(bookworm_class_5_elm2, s3, "true",  s4).

move(bookworm_class_5_elm2, s4, say).
text(bookworm_class_5_elm2, s4, "Ik herinner me nog de vorige keer dat ik hier was. Ik werd hier verwelkomd om te leren hoe ik een 'grappig vriendje' kon zijn. We hebben toen zoveel plezier gehad!").
next(bookworm_class_5_elm2, s4, "true",  s5).

move(bookworm_class_5_elm2, s5, say).
text(bookworm_class_5_elm2, s5, "Ik stond hier op deze tafel bij de kinderen die vorig jaar in groep 5 zaten. Weet iemand waar ze allemaal heen zijn gegaan?").
moveConfig(bookworm_class_5_elm5, s5, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s5, "resume", s6).

move(bookworm_class_5_elm2, s6, say).
text(bookworm_class_5_elm2, s6, "Precies! Ze zitten nu in groep 6! Dus nu heb ik het geluk dat ik jullie allemaal mag ontmoeten.").
next(bookworm_class_5_elm2, s6, "true",  s7).

move(bookworm_class_5_elm1, s7, say).
text(bookworm_class_5_elm1, s7, "En weten jullie misschien wie ik ben?").
moveConfig(bookworm_class_5_elm1, s7, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm1, s7, "resume", s8).

move(bookworm_class_5_elm1, s8, say).
text(bookworm_class_5_elm1, s8, "Ik ben Leo, dus, een robot uit de Nao familie.").
next(bookworm_class_5_elm1, s8, "true",  s9).

move(bookworm_class_5_elm1, s9, say).
text(bookworm_class_5_elm1, s9, "Vorig jaar kwam ik hier met Lena. En deze keer hebben we ook Mike die met ons meedoet. ").
next(bookworm_class_5_elm1, s9, "true",  s10).

move(bookworm_class_5_elm1, s10, say).
text(bookworm_class_5_elm1, s10, "Mike en ik, hebben in het verleden zoveel avonturen samen beleefd. Ik ben erg blij dat hij vandaag bij ons is als we aan een nieuwe reis beginnen.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 2 - engaging with the teacher]
minidialog(bookworm_class_5_elm2, [type=classwide, function=teacher_greeting]).
move(bookworm_class_5_elm2, s1, say).
text(bookworm_class_5_elm2, s1, "En mag ik vragen of de leraar naar me toe komt om gedag te zeggen?").
next(bookworm_class_5_elm2, s1, "true",  s2).

move(bookworm_class_5_elm2, s2, say).
text(bookworm_class_5_elm2, s2, "Juffrouw Dorothy? Juffrouw Dorothy, je bent zoveel veranderd. Je hebt nu zo'n mooie baard!").
moveConfig(bookworm_class_5_elm2, s2, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s2, "resume", s3).
%… class reacts …

move(bookworm_class_5_elm2, s3, say).
text(bookworm_class_5_elm2, s3, "Oh nee, heb ik het fout? Wie is dit?").
moveConfig(bookworm_class_5_elm2, s3, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s3, "resume", s4).
%… class reacts …

move(bookworm_class_5_elm2, s4, say).
text(bookworm_class_5_elm2, s4, "Oh, dit is inderdaat meester Coen! Laat me eens kijken wat ik over deze meester weet.").
moveConfig(bookworm_class_5_elm2, s4, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s4, "resume", s5).
%… class reacts …

move(bookworm_class_5_elm2, s5, say).
text(bookworm_class_5_elm2, s5, "Ah, ik zie het: Hij houdt niet van discipline! Toch? En alles is gewoon lekker chill hier en iedereen kan doen wat hij wil!").
moveConfig(bookworm_class_5_elm2, s5, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s5, "resume", s6).
%… class reacts … noooo

move(bookworm_class_5_elm2, s6, say).
text(bookworm_class_5_elm2, s6, "Oh, heb ik het weer fout! Dat was een andere leraar, Coen Chillman, op een andere school. Mijn excuses, Meester Coen. Misschien moet ik mijn gegevens vaker bijwerken!?").
next(bookworm_class_5_elm2, s6, "true",  s7).
%"Klopt het dat Meester Coen van Judo houdt?"
%“Heeft hij een judo band dan?”
%… class reacts … yess
%“Opvallend. Dan gedraag ik me maar beter!”

%"End greeting.").


