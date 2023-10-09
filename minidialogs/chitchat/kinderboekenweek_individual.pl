%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Chit chat interaction for project kickoff during Kinderboekenweek for project%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(kinderboekenweek_individual, [type=functional, function=greeting]).

move(kinderboekenweek_individual, s1, say).
text(kinderboekenweek_individual,  s1, "Hallo %first_name%! Wat leuk dat je langs komt. We gaan vandaar kletsen over boeken").
next(kinderboekenweek_individual,  s1, "true",  s2).

move(kinderboekenweek_individual, s2, say).
text(kinderboekenweek_individual,  s2, "Ik hoor altijd zulke geweldige verhalen over menselijke avonturen in boeken.").
next(kinderboekenweek_individual,  s2, "true",  s3).

move(kinderboekenweek_individual, s3, say).
text(kinderboekenweek_individual,  s3, "Ik droom er soms van om de hoofdpersoon in een boek te zijn.").
next(kinderboekenweek_individual,  s3, "true",  s4).

move(kinderboekenweek_individual, s4, say).
text(kinderboekenweek_individual,  s4, "Reizend door de ruimte of door de tijd, en dan dappere helden te ontmoeten.").
next(kinderboekenweek_individual,  s4, "true",  s5).

move(kinderboekenweek_individual, s5, say).
text(kinderboekenweek_individual,  s5, "Bizar leuk als de held ook een robot is. ").
next(kinderboekenweek_individual,  s5, "true",  s6).

move(kinderboekenweek_individual, s6, question).
moveConfig(kinderboekenweek_individual, s6, [type=yesno, context='answer_yesno']).
text(kinderboekenweek_individual, s6, "Zou jij ook de hoofdpersoon in een boek willen zijn?").
next(kinderboekenweek_individual, s6, "answer_yes", s7ja1).
next(kinderboekenweek_individual, s6, "answer_no", s7nee1).
next(kinderboekenweek_individual, s6, "answer_dontknow", s7nee1).
next(kinderboekenweek_individual, s6, "fail", s7ja1).

move(kinderboekenweek_individual, s7ja1, question).
moveConfig(kinderboekenweek_individual, s7ja1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(kinderboekenweek_individual, s7ja1, "wie zou je dan willen ontmoeten in het boek?").
next(kinderboekenweek_individual, s7ja1, "success", s7ja2).
next(kinderboekenweek_individual, s7ja1, "fail", s7ja2).

move(kinderboekenweek_individual, s7ja2, say).
text(kinderboekenweek_individual,  s7ja2, "Bizar! Misschien ga ik dat boek ooit schrijven.").
next(kinderboekenweek_individual,  s7ja2, "true",  s8).

move(kinderboekenweek_individual, s7nee1, question).
moveConfig(kinderboekenweek_individual, s7nee1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(kinderboekenweek_individual, s7nee1, "oh waarom niet?").
next(kinderboekenweek_individual, s7nee1, "success", s7nee2).
next(kinderboekenweek_individual, s7nee1, "fail", s7nee2).

move(kinderboekenweek_individual, s7nee2, say).
text(kinderboekenweek_individual,  s7nee2, "Oh dat snap ik wel.").
next(kinderboekenweek_individual,  s7nee2, "true",  s8).

move(kinderboekenweek_individual, s8, say).
text(kinderboekenweek_individual,  s8, "Robots van de Rommelmarkt is mijn favoriete boek. Ik heb het meegenomen.").
next(kinderboekenweek_individual,  s8, "true",  s9).

move(kinderboekenweek_individual, s9, say).
text(kinderboekenweek_individual,  s9, "Het gaat over een kindje dat een robot koopt op de rommelmarkt. ").
next(kinderboekenweek_individual,  s9, "true",  s10).

move(kinderboekenweek_individual, s10, say).
text(kinderboekenweek_individual,  s10, "En het kindje leert de robot dan te lezen en schrijven. Hoe gaaf is dat.").
next(kinderboekenweek_individual,  s10, "true",  s11).

move(kinderboekenweek_individual, s11, say).
text(kinderboekenweek_individual,  s11, "Ik zou nog wel meer boeken over robots willen lezen. ").
next(kinderboekenweek_individual,  s11, "true",  s12).

move(kinderboekenweek_individual, s12, question).
moveConfig(kinderboekenweek_individual, s12, [type=yesno, context='answer_yesno']).
text(kinderboekenweek_individual, s12, "Ken jij nog een ander leuk boek waar een robot in voorkomt?").
next(kinderboekenweek_individual, s12, "answer_yes", s13ja1).
next(kinderboekenweek_individual, s12, "answer_no", s13nee1).
next(kinderboekenweek_individual, s12, "answer_dontknow", s13nee1).
next(kinderboekenweek_individual, s12, "fail", s13ja1).

move(kinderboekenweek_individual, s13ja1, question).
moveConfig(kinderboekenweek_individual, s13ja1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(kinderboekenweek_individual, s13ja1, "Top, welk boek dan?").
next(kinderboekenweek_individual, s13ja1, "success", s13ja2).
next(kinderboekenweek_individual, s13ja1, "fail", s13ja2).

move(kinderboekenweek_individual, s13ja2, question).
moveConfig(kinderboekenweek_individual, s13ja2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(kinderboekenweek_individual, s13ja2, "dat klinkt spannend! Vertel me er meer over!").
next(kinderboekenweek_individual, s13ja2, "success", s13ja3).
next(kinderboekenweek_individual, s13ja2, "fail", s13ja3).

move(kinderboekenweek_individual, s13ja3, say).
text(kinderboekenweek_individual,  s13ja3, "Bizar!").
next(kinderboekenweek_individual,  s13ja3, "true",  s14).

move(kinderboekenweek_individual, s13nee1, say).
text(kinderboekenweek_individual,  s13nee1, "Dan raad ik de Robot van de Rommelmarkt aan.").
next(kinderboekenweek_individual,  s13nee1, "true",  s14).

move(kinderboekenweek_individual, s14, question).
moveConfig(kinderboekenweek_individual, s14, [type=yesno, context='answer_yesno']).
text(kinderboekenweek_individual, s14, "Lees je eigenlijk veel?").
next(kinderboekenweek_individual, s14, "answer_yes", s15ja1).
next(kinderboekenweek_individual, s14, "answer_no", s15nee1).
next(kinderboekenweek_individual, s14, "answer_dontknow", s15nee1).
next(kinderboekenweek_individual, s14, "fail", s15ja1).

move(kinderboekenweek_individual, s15ja1, say).
text(kinderboekenweek_individual,  s15ja1, "Mooi zeg. Lezen is ook bizar leuk.").
next(kinderboekenweek_individual,  s15ja1, "true",  s16).

move(kinderboekenweek_individual, s15nee1, question).
moveConfig(kinderboekenweek_individual, s15nee1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(kinderboekenweek_individual, s15nee1, " Waar loop je tegen aan?").
next(kinderboekenweek_individual, s15nee1, "success", s15nee2).
next(kinderboekenweek_individual, s15nee1, "fail", s15nee2).

move(kinderboekenweek_individual, s15nee2, say).
text(kinderboekenweek_individual,  s15nee2, "Oh dat snap ik ook wel.").
next(kinderboekenweek_individual,  s15nee2, "true",  s16).

move(kinderboekenweek_individual, s16, question).
moveConfig(kinderboekenweek_individual, s16, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(kinderboekenweek_individual, s16, " En wat zou je er van vinden om elke week met mij te kletsen over een boek?").
next(kinderboekenweek_individual, s16, "success", s17).
next(kinderboekenweek_individual, s16, "fail", s17).

move(kinderboekenweek_individual, s17, say).
text(kinderboekenweek_individual,  s17, "Bizar!").
next(kinderboekenweek_individual,  s17, "true",  s18).

move(kinderboekenweek_individual, s18, say).
text(kinderboekenweek_individual,  s18, "He %first_name% zullen we een stukje lezen uit dit boek? Of beter gezegd").
next(kinderboekenweek_individual,  s18, "true",  s19).

move(kinderboekenweek_individual, s19, question).
moveConfig(kinderboekenweek_individual, s19, [type=yesno, context='answer_yesno']).
text(kinderboekenweek_individual, s19, "Zou je een stukje aan mij willen voorlezen?").
next(kinderboekenweek_individual, s19, "answer_yes", s20ja1).
next(kinderboekenweek_individual, s19, "answer_no", s20nee1).
next(kinderboekenweek_individual, s19, "answer_dontknow", s20nee1).
next(kinderboekenweek_individual, s19, "fail", s20ja1).

move(kinderboekenweek_individual, s20ja1, say).
text(kinderboekenweek_individual,  s20ja1, "Super!").
next(kinderboekenweek_individual,  s20ja1, "true",  s20ja2).

move(kinderboekenweek_individual, s20ja2, say).
text(kinderboekenweek_individual,  s20ja2, "Sla het boek open op pagina 7 en lees die bladzijde.").
next(kinderboekenweek_individual,  s20ja2, "true",  s20ja3).

move(kinderboekenweek_individual, s20ja3, say).
text(kinderboekenweek_individual,  s20ja3, "En als je klaar bent kun je op mijn teen drukken onder het groene lampje.").
moveConfig(kinderboekenweek_individual, s20ja3, [eventListener=['true'='RightBumperPressed']]).
leds(kinderboekenweek_individual, s20ja3, direct, ["RightFootLeds"], ["green"]).
next(kinderboekenweek_individual,  s20ja3, "true",  s20ja4).

move(kinderboekenweek_individual, s20ja4, say).
text(kinderboekenweek_individual,  s20ja4, "Heel erg bedankt. Wat heb je dat goed voorgelezen! Bizar.").
leds(kinderboekenweek_individual, s20ja4, reset).
next(kinderboekenweek_individual,  s20ja4, "true",  s21).

move(kinderboekenweek_individual, s20nee1, say).
text(kinderboekenweek_individual,  s20nee1, "Dan lees ik een stukje voor.").
next(kinderboekenweek_individual,  s20nee1, "true",  s20nee2).

move(kinderboekenweek_individual, s20nee2, say).
text(kinderboekenweek_individual,  s20nee2, "De kinderen zaten aan hun witte tafels, allemaal met een koptelefoon op.").
next(kinderboekenweek_individual,  s20nee2, "true",  s20nee3).

move(kinderboekenweek_individual, s20nee3, say).
text(kinderboekenweek_individual,  s20nee3, "Ze luisterden naar de centrale reken meester, die hun sommen opgaf").
next(kinderboekenweek_individual,  s20nee3, "true",  s20nee4).

move(kinderboekenweek_individual, s20nee4, say).
text(kinderboekenweek_individual,  s20nee4, "Ze rekenden die uit door toetsen aan te slaan op de rekenmachientjes die voor hen stonden.").
next(kinderboekenweek_individual,  s20nee4, "true",  s20nee5).

move(kinderboekenweek_individual, s20nee5, say).
text(kinderboekenweek_individual,  s20nee5, "Als het antwoord goed was, verscheen het het in blauwe cijfers op het scherm. Was het fout, dan waren de cijers oranje.").
next(kinderboekenweek_individual,  s20nee5, "true",  s20nee6).

move(kinderboekenweek_individual, s20nee6, say).
text(kinderboekenweek_individual,  s20nee6, "Dat laatste gebeurde niet vaak, want de kinderen hoefden niets zelf uit te rekenen. Dat deden de machines.").
next(kinderboekenweek_individual,  s20nee6, "true",  s20nee7).

move(kinderboekenweek_individual, s20nee7, say).
text(kinderboekenweek_individual,  s20nee7, "Maar ja, je kon altijd de verkeerde toets aanslaan.").
next(kinderboekenweek_individual,  s20nee7, "true",  s20nee8).

move(kinderboekenweek_individual, s20nee8, say).
text(kinderboekenweek_individual,  s20nee8, "Zo even tot hier.").
next(kinderboekenweek_individual,  s20nee8, "true",  s21).

move(kinderboekenweek_individual, s21, say).
text(kinderboekenweek_individual,  s21, "Vanmiddag als ik thuis ben ga ik gelijk verder lezen.").
next(kinderboekenweek_individual,  s21, "true",  s22).

move(kinderboekenweek_individual, s22, say).
text(kinderboekenweek_individual,  s22, "Het klinkt wel een beetje als een saaie manier van rekenen, als je niets zelf meer hoeft uit te rekenen.").
next(kinderboekenweek_individual,  s22, "true",  s23).

move(kinderboekenweek_individual, s23, say).
text(kinderboekenweek_individual,  s23, "Weet je, boeken kunnen ons naar zoveel verschillende plekken brengen, zelfs zonder dat we ons huis verlaten.").
next(kinderboekenweek_individual,  s23, "true",  s24).

move(kinderboekenweek_individual, s24, say).
text(kinderboekenweek_individual,  s24, "En het beste is dat we elke keer iets nieuws kunnen ontdekken!").
next(kinderboekenweek_individual,  s24, "true",  s25).

move(kinderboekenweek_individual, s25, say).
text(kinderboekenweek_individual,  s25, "Ik hoop dat je vele geweldige reizen zult hebben door de pagina's!").
next(kinderboekenweek_individual,  s25, "true",  s26).

move(kinderboekenweek_individual, s26, say).
text(kinderboekenweek_individual,  s26, "Want elke keer dat je een boek opent, begint er een nieuw avontuur.").
next(kinderboekenweek_individual,  s26, "true",  s27).

move(kinderboekenweek_individual, s27, say).
text(kinderboekenweek_individual,  s27, "Tot ziens, %first_name%, en blijf lezen met plezier!").

