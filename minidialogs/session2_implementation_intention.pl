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
text(implementation_intention,  s13, "Wij gaan onze Leeskompas maken met een boekenlegger.").
next(implementation_intention, s13, 'true', s14).

move(implementation_intention, s14, question).
moveConfig(implementation_intention, s14, [type=input, context="boekenlegger_keuze", options=['linker', 'middelste', 'rechter'], fast=yes, umVariable=boekenlegger]).
text(implementation_intention, s14, "Welke vind je het mooist? De linker, middelste of de rechter?").
next(implementation_intention, s14, "success", s15).
next(implementation_intention, s14, "fail", s16).

move(implementation_intention, s15, say).
text(implementation_intention,  s15, "Goede keuze!").
next(implementation_intention, s15, 'true', s16).

move(implementation_intention, s16, say).
text(implementation_intention,  s16, "Pak de boekenlegger die je gekozen hebt en de pen.").
next(implementation_intention, s16, 'true', s17).

move(implementation_intention, s17, say).
text(implementation_intention,  s17, "Om het Leeskompas compleet te maken moeten we twee dingen invullen.").
next(implementation_intention, s17, 'true', s18).

move(implementation_intention, s18, say).
text(implementation_intention,  s18, "Het Leeskompas begint met een als-gedeelte.").
next(implementation_intention, s18, 'true', s19).

move(implementation_intention, s19, say).
text(implementation_intention,  s19, "Dit geeft antwoord op de vraag: Wanneer wil ik mijn boek lezen?").
next(implementation_intention, s19, 'true', s20).

move(implementation_intention, s20, say).
text(implementation_intention,  s20, "De truc werkt het beste als de situatie die je kiest vaak voorkomt en bij jou past.").
next(implementation_intention, s20, 'true', s21).

move(implementation_intention, s21, say).
text(implementation_intention,  s21, "Ook is het beter als het van buitenaf komt.").
next(implementation_intention, s21, 'true', s22).

move(implementation_intention, s22, say).
text(implementation_intention,  s22, "Stel bijvoorbeeld dat ik een Leeskompas wil maken voor mezelf.").
next(implementation_intention, s22, 'true', s23).

move(implementation_intention, s23, say).
text(implementation_intention,  s23, "Dan zou ik beter niet als ik me verveel kunnen kiezen, omdat dat een gevoel is van binnenuit.").
next(implementation_intention, s23, 'true', s24).

move(implementation_intention, s24, say).
text(implementation_intention,  s24, "Maar bijvoorbeeld als ik aan mijn oplader lig, want dat is wat concreter.").
next(implementation_intention, s24, 'true', s25).

move(implementation_intention, s25, question).
moveConfig(implementation_intention, s25, [type=yesno, context='answer_yesno']).
text(implementation_intention,  s25, "Heb je al een idee welk als-gedeelte bij jou zou passen?").
next(implementation_intention, s25, 'answer_yes', s26y).
next(implementation_intention, s25, 'answer_no', s26n).
next(implementation_intention, s25, 'answer_dontknow', s26n).
next(implementation_intention, s25, 'fail', s26n).

move(implementation_intention, s26y, say).
text(implementation_intention,  s26y, "Super!").
next(implementation_intention, s26y, 'true', s27).

move(implementation_intention, s26n, say).
text(implementation_intention,  s26n, "Je zou bijvoorbeeld kunnen kiezen om te lezen na het avondeten of na het tandenpoetsen. Wat goed voor jou kan werken.").
next(implementation_intention, s26n, 'true', s27).

move(implementation_intention, s27, say).
text(implementation_intention,  s27, "Schrijf dat nu op de boekenlegger. En als je klaar bent kun je op mijn teen drukken onder het groene lampje.").
moveConfig(implementation_intention, s27, [eventListener=['true'='RightBumperPressed']]).
leds(implementation_intention, s27, direct, ["RightFootLeds"], ["green"]).
next(implementation_intention, s27, 'true', s28).

move(implementation_intention, s28, say).
text(implementation_intention,  s28, "Het tweede gedeelte van het Leeskompas is het dan-gedeelte.").
leds(implementation_intention, s28, reset).
next(implementation_intention, s28, 'true', s29).

move(implementation_intention, s29, say).
text(implementation_intention,  s29, "Hierin beschrijf je precies hoe je je boek gaat lezen op het dan-moment.").
next(implementation_intention, s29, 'true', s30).

move(implementation_intention, s30, say).
text(implementation_intention,  s30, "Je zou bijvoorbeeld een hoofdstuk of een paar pagina's uit je boek kunnen lezen.").
next(implementation_intention, s30, 'true', s31).

move(implementation_intention, s31, say).
text(implementation_intention,  s31, "Schrijf nu het dan-gedeelte op de boekenlegger. Als je klaar bent, weet je waar je kunt drukken.").
moveConfig(implementation_intention, s31, [eventListener=['true'='RightBumperPressed']]).
leds(implementation_intention, s31, direct, ["RightFootLeds"], ["green"]).
next(implementation_intention,  s31, "true",  s32).

move(implementation_intention, s32, say).
text(implementation_intention,  s32, "Bizar mooi!").
leds(implementation_intention, s32, reset).
