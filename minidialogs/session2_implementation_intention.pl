%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	     Session 2: Implementation Intension           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

move(implementation_intention, s1, say).
text(implementation_intention,  s1, "Ik zal je een geheimpje vertellen.").
next(implementation_intention,  s1, "true",  s2).

move(implementation_intention, s2, say).
text(implementation_intention,  s2, "Ik heb een speciale truc waarmee jij makkelijker kan lezen!").
next(implementation_intention,  s2, "true",  s3).

move(implementation_intention, s3, question).
moveConfig(implementation_intention, s3, [type=yesno, context='answer_yesno']).
text(implementation_intention,  s3, "Heb jij wel eens dat je van plan bent om te lezen, maar dat je het toch niet doet?").
next(implementation_intention, s3, 'answer_yes', s4y).
next(implementation_intention, s3, 'answer_no', s4n).
next(implementation_intention, s3, 'answer_dontknow', s4d).
next(implementation_intention, s3, 'fail', s4f).

move(implementation_intention, s4y, say).
text(implementation_intention,  s4y, "Het is ook lastig om je aan zoiets te houden.").
next(implementation_intention, s4y, 'true', s5y).

move(implementation_intention, s5y, say).
text(implementation_intention,  s5y, "Soms vergeet je het, kom je er niet aan toe, of heb je op dat moment geen zin.").
next(implementation_intention, s5y, 'true', s6y).

move(implementation_intention, s6y, say).
text(implementation_intention,  s6y, "Gelukkig helpt mijn speciale truc hier goed bij!").
next(implementation_intention, s6y, 'true', s8).

move(implementation_intention, s4n, say).
text(implementation_intention,  s4n, "Wat fijn om te horen!").
next(implementation_intention, s4n, 'true', s5n).

move(implementation_intention, s5n, say).
text(implementation_intention,  s5n, "Ook bij mensen die zich goed aan hun eigen plannen kunnen houden helpt mijn truc.").
next(implementation_intention, s5n, 'true', s6n).

move(implementation_intention, s6n, say).
text(implementation_intention,  s6n, "Zo hoef je minder na te denken over wanneer je wilt lezen.").
next(implementation_intention, s6n, 'true', s7n).

move(implementation_intention, s7n, say).
text(implementation_intention,  s7n, "Dan gaat het meer van zelf.").
next(implementation_intention, s7n, 'true', s8).

move(implementation_intention, s4d, say).
text(implementation_intention,  s4d, "Nee, snap ik!").
next(implementation_intention, s4d, 'true', s5d).

move(implementation_intention, s5df, say).
text(implementation_intention,  s5df, "Mijn truc werkt bij mensen die hier moeite mee hebben.").
next(implementation_intention, s5df, 'true', s6d).

move(implementation_intention, s6df, say).
text(implementation_intention,  s6df, "Maar het helpt ook mensen die er juist geen moeite mee hebben.").
next(implementation_intention, s6df, 'true', s8).

move(implementation_intention, s4f, say).
text(implementation_intention,  s4f, "Oh, oké.").
next(implementation_intention, s4f, 'true', s5df).

move(implementation_intention, s8, question).
moveConfig(implementation_intention, s8, [type=yesno, context='answer_yesno']).
text(implementation_intention,  s8, "Wil je er samen met mij een maken?").
next(implementation_intention, s8, 'answer_yes', s9y).
next(implementation_intention, s8, 'answer_no', s9n).
next(implementation_intention, s8, 'answer_dontknow', s9d).
next(implementation_intention, s8, 'fail', s9f).

move(implementation_intention, s9y, say).
text(implementation_intention,  s9y, "Leuk! Dan zal ik mijn geheime truc uitleggen.").
next(implementation_intention, s9y, 'true', s11).

move(implementation_intention, s9n, say).
text(implementation_intention,  s9n, "Ah toe, laten we het toch proberen!").
next(implementation_intention, s9n, 'true', s10n).

move(implementation_intention, s10n, say).
text(implementation_intention,  s10n, "Ik beloof dat het je zal helpen!").
next(implementation_intention, s10n, 'true', s11).

move(implementation_intention, s9d, say).
text(implementation_intention,  s9d, "Laten we het anders gewoon proberen.").
next(implementation_intention, s9d, 'true', s11).

move(implementation_intention, s9f, say).
text(implementation_intention,  s9f, "Ik begreep dat niet helemaal, maar laten we het gewoon doen.").
next(implementation_intention, s9f, 'true', s11).

move(implementation_intention, s11, say).
text(implementation_intention,  s11, "De truc heet: Het Leeskompas.").
next(implementation_intention, s11, 'true', s12).

move(implementation_intention, s12, say).
text(implementation_intention,  s12, "Het heet zo omdat je er je leesplannen mee kan navigeren.").
next(implementation_intention, s12, 'true', s13).

move(implementation_intention, s13, say).
text(implementation_intention,  s13, "Het Leeskompas begint met een als-gedeelte.").
next(implementation_intention, s13, 'true', s14).

move(implementation_intention, s14, say).
text(implementation_intention,  s14, "Dit geeft antwoord op de vraag: Wanneer wil ik mijn boek lezen?").
next(implementation_intention, s14, 'true', s15).

move(implementation_intention, s15, say).
text(implementation_intention,  s15, "De truc werkt het beste als de situatie die je kiest vaak voorkomt en bij jou past.").
next(implementation_intention, s15, 'true', s16).

move(implementation_intention, s16, say).
text(implementation_intention,  s16, "Ook is het beter als het van buitenaf komt.").
next(implementation_intention, s16, 'true', s17).

move(implementation_intention, s17, say).
text(implementation_intention,  s17, "Stel bijvoorbeeld dat ik een Leeskompas wil maken voor mezelf.").
next(implementation_intention, s17, 'true', s18).

move(implementation_intention, s18, say).
text(implementation_intention,  s18, "Dan zou ik beter niet als ik me verveel kunnen kiezen, omdat dat een gevoel is van binnenuit.").
next(implementation_intention, s18, 'true', s19).

move(implementation_intention, s19, say).
text(implementation_intention,  s19, "Maar bijvoorbeeld als ik aan mijn oplader lig, want dat is wat concreter.").
next(implementation_intention, s19, 'true', s20).

move(implementation_intention, s20, question).
moveConfig(implementation_intention, s20, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(implementation_intention, s20, "Heb je al een idee welk als-gedeelte bij jou zou passen?").
next(implementation_intention, s20, "success", s21).
next(implementation_intention, s20, "fail", s21).

move(implementation_intention, s21, say).
text(implementation_intention,  s21, "oké!").
next(implementation_intention, s21, 'true', s22).

move(implementation_intention, s22, say).
text(implementation_intention,  s22, "Het tweede gedeelte van het Leeskompas is het dan-gedeelte.").
next(implementation_intention, s22, 'true', s23).

move(implementation_intention, s23, say).
text(implementation_intention,  s23, "Hierin beschrijf je precies hoe je je boek gaat lezen op het dan-moment.").
next(implementation_intention, s23, 'true', s24).

move(implementation_intention, s24, say).
text(implementation_intention,  s24, "Je zou bijvoorbeeld een hoofdstuk of een paar pagina's uit je boek kunnen lezen.").
next(implementation_intention, s24, 'true', s25).

move(implementation_intention, s25, say).
text(implementation_intention,  s25, "Nu kun je er zelf 1 gaan maken.").
next(implementation_intention, s25, 'true', s26).

move(implementation_intention, s26, say).
text(implementation_intention,  s26, "Ik heb hier drie boekenleggers waarop je jouw Leeskompas kan schrijven.").
next(implementation_intention, s26, 'true', s27).

move(implementation_intention, s27, question).
moveConfig(example_combined, s6, [type=input, context="boekenlegger_keuze", options=['linker', 'middelste', 'rechter'], fast=yes, umVariable=boekenlegger]).
text(implementation_intention, s27, "Welke zou jij graag als boekenlegger willen gebruiken?").
next(implementation_intention, s27, "linker", s28).
next(implementation_intention, s27, "middelste", s28).
next(implementation_intention, s27, "rechter", s28).
next(implementation_intention, s27, "fail", s29).

move(implementation_intention, s29, say).
text(implementation_intention,  s29, "Goede keus!").
next(implementation_intention, s29, 'true', s30).

move(implementation_intention, s30, say).
text(implementation_intention,  s30, "Dan kun je nu jouw plan op je boekenlegger schrijven.").
next(implementation_intention, s30, 'true', s31).

move(implementation_intention, s31, say).
text(implementation_intention,  s31, "En als je klaar bent kun je op mijn teen drukken onder het groene lampje.").
moveConfig(implementation_intention, s31, [eventListener=['true'='RightBumperPressed']]).
leds(implementation_intention, s31, direct, ["RightFootLeds"], ["green"]).
next(implementation_intention,  s31, "true",  s32).

move(implementation_intention, s32, say).
text(implementation_intention,  s32, "Bizar mooi!").
leds(implementation_intention, s32, reset).
