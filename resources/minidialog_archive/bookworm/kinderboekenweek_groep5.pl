%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Classwide/Plenary activity for project kickoff during Kinderboekenweek for project%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(bookworm_class_5_elm1, [type=classwide, function=greeting]).
move(bookworm_class_5_elm1, s1, say).
text(bookworm_class_5_elm1, s1, "Hallo liefe groep %group_level%! Wat leuk dat ik jullie vandaag mag ontmoeten!").
anim(bookworm_class_5_elm1, s1, file, 'resources/gestures/wave1.json').
next(bookworm_class_5_elm1, s1, "true",  s3).

move(bookworm_class_5_elm1, s3, say).
text(bookworm_class_5_elm1, s3, "Vorig jaar hebben jullie me waarschijnlijk naar de groepen van de oudere kinderen zien gaan! Misschien dachten jullie toen: wanneer komt hij naar onze groep?").
next(bookworm_class_5_elm1, s3, "true",  s4).

move(bookworm_class_5_elm1, s4, say).
text(bookworm_class_5_elm1, s4, "Ik herinner me nog de vorige keer dat ik hier was. Ik werd hier verwelkomd om te leren hoe ik een 'grappig vriendje' kon zijn. We hebben toen zoveel plezier gehad!").
next(bookworm_class_5_elm1, s4, "true",  s5a).

move(bookworm_class_5_elm1, s5a, say).
anim(bookworm_class_5_elm1, s5a, file, 'resources/gestures/surprised.json').
next(bookworm_class_5_elm1, s5a, "true",  s5).

move(bookworm_class_5_elm1, s5, say).
text(bookworm_class_5_elm1, s5, "Ik stond hier op deze tafel bij de kinderen die vorig jaar in groep 5 zaten. Weet iemand waar ze allemaal heen zijn gegaan?").
moveConfig(bookworm_class_5_elm1, s5, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm1, s5, "resume", s6).

move(bookworm_class_5_elm1, s6, say).
text(bookworm_class_5_elm1, s6, "Oh, dat is logisch! Ze zitten nu in groep 6! En nu zijn jullie nieuwe groep 5 kindjes. Dus nu heb ik het geluk dat ik jullie allemaal mag ontmoeten.").
next(bookworm_class_5_elm1, s6, "true",  s7).

move(bookworm_class_5_elm1, s7, say).
text(bookworm_class_5_elm1, s7, "En weten jullie misschien wie ik ben?").
moveConfig(bookworm_class_5_elm1, s7, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm1, s7, "resume", s8).

move(bookworm_class_5_elm1, s8, say).
text(bookworm_class_5_elm1, s8, "Ik ben Leo, dus, een robot uit de Nao familie.").
next(bookworm_class_5_elm1, s8, "true",  s9).

move(bookworm_class_5_elm1, s9, say).
text(bookworm_class_5_elm1, s9, "Vorig jaar kwam ik hier met Lena om grapjes te leren maken. En vandaag wil ik jullie graag uitnodigen om een nieuwe reis te beginnen.").
next(bookworm_class_5_elm1, s9, "true",  s10).

move(bookworm_class_5_elm1, s10, say).
text(bookworm_class_5_elm1, s10, "En wat onzettend leuk dat onze nieuwe reis begint tijdens de Kinderboekenweek!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 2 - engaging with the teacher]
minidialog(bookworm_class_5_elm2, [type=classwide, function=teacher_greeting]).
move(bookworm_class_5_elm2, s1, say).
text(bookworm_class_5_elm2, s1, "En mag ik vragen of jullie docent naar me toe komt om gedag te zeggen?").
moveConfig(bookworm_class_5_elm2, s1, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s1, "resume", s2).

move(bookworm_class_5_elm2, s2, say).
text(bookworm_class_5_elm2, s2, "Juffrouw Dorothy? Juffrouw Dorothy, je bent zoveel veranderd. Je hebt nu zo'n mooie baard!").
next(bookworm_class_5_elm2, s2, "true", s2a).

move(bookworm_class_5_elm2, s2a, say).
anim(bookworm_class_5_elm2, s2a, file, 'resources/gestures/arm_close_mouth.json').
audio(bookworm_class_5_elm2, s2a, file, 'resources/sounds/nao_laugh.wav').
next(bookworm_class_5_elm2, s2a, "true", s3).

move(bookworm_class_5_elm2, s3, say).
anim(bookworm_class_5_elm5, s3, file, 'resources/gestures/arms_to_face.json').
text(bookworm_class_5_elm2, s3, "Oh nee, kinderen, ik denk dat dit, NIET, juffrouw Dorothy is! Wie is dit dan?").
moveConfig(bookworm_class_5_elm2, s3, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s3, "resume", s4).
%… class reacts …

move(bookworm_class_5_elm2, s4, say).
text(bookworm_class_5_elm2, s4, "Oh, dat is inderdaad Meester Coen! Laat me eens kijken wat ik allemaal over Meester Coen weet.").
moveConfig(bookworm_class_5_elm2, s4, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s4, "resume", s5).
%… class reacts …

move(bookworm_class_5_elm2, s5, say).
text(bookworm_class_5_elm2, s5, "Ah, ik zie het. Hij houdt niet echt van discipline, hè? Alles is hier gewoon lekker Tsjil, of niet?").
moveConfig(bookworm_class_5_elm2, s5, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s5, "resume", s6).
%… class reacts … noooo

move(bookworm_class_5_elm2, s6, say).
text(bookworm_class_5_elm2, s6, "Oh, heb ik het weer fout! Dat was een andere leraar, Coen Tsjilman, op een andere school.").
next(bookworm_class_5_elm2, s6, "true",  s6a).

move(bookworm_class_5_elm2, s6a, say).
anim(bookworm_class_5_elm2, s6a, file, 'resources/gestures/arm_close_mouth.json').
audio(bookworm_class_5_elm2, s6a, file, 'resources/sounds/nao_laugh.wav').
next(bookworm_class_5_elm2, s6a, "true",  s6b).

move(bookworm_class_5_elm2, s6b, say).
text(bookworm_class_5_elm2, s6b, "Mijn excuses, Meester Coen. Misschien moet ik mijn data vaker bijwerken!?").
next(bookworm_class_5_elm2, s6b, "true",  s7).

move(bookworm_class_5_elm2, s7, say).
text(bookworm_class_5_elm2, s7, "Of misschien kan ik in plaats van te raden, het zelf aan Meester Coen vragen. Wat vind je van judo?").
moveConfig(bookworm_class_5_elm2, s7, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s7, "resume", s8).

move(bookworm_class_5_elm2, s8, say).
text(bookworm_class_5_elm2, s8, "Opvallend! Heb je misschien ook een judo band?").
moveConfig(bookworm_class_5_elm2, s8, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(bookworm_class_5_elm2, s8, "resume", s9).

move(bookworm_class_5_elm2, s9, say).
text(bookworm_class_5_elm2, s9, "Fascinerend! Bedankt voor het delen!").
next(bookworm_class_5_elm2, s9, "true",  s10).

move(bookworm_class_5_elm2, s10, say).
anim(bookworm_class_5_elm2, s10, file, 'resources/gestures/wave1.json').
text(bookworm_class_5_elm2, s10, "En leuk om je te ontmoeten, Meneer Coen!").

