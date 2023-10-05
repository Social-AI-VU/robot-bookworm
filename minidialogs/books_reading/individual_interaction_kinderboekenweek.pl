%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Chit chat interaction for project kickoff during Kinderboekenweek for project%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(bookworm_individual, [type=functional, function=greeting]).

move(bookworm_individual, s1, say).
text(bookworm_individual,  s1, "Hallo %first_name%! Wat leuk dat je langs komt. We gaan vandaar kletsen over boeken").
next(bookworm_individual,  s1, "true",  s2).

move(bookworm_individual, s2, say).
text(bookworm_individual,  s2, "Ik hoor altijd zulke geweldige verhalen over menselijke avonturen in boeken.").
next(bookworm_individual,  s2, "true",  s3).

move(bookworm_individual, s3, say).
text(bookworm_individual,  s3, "Ik droom er soms van om de hoofdpersoon in een boek te zijn.").
next(bookworm_individual,  s3, "true",  s4).

move(bookworm_individual, s4, say).
text(bookworm_individual,  s4, "Reizend door de ruimte of door de tijd, en dan dappere helden te ontmoeten.").
next(bookworm_individual,  s4, "true",  s5).

move(bookworm_individual, s5, say).
text(bookworm_individual,  s5, "Bizar leuk als de held ook een robot is. ").
next(bookworm_individual,  s5, "true",  s6).

move(bookworm_individual, s6, question).
moveConfig(bookworm_individual, s6, [type=yesno, context='answer_yesno']).
text(bookworm_individual, s6, "Zou jij ook de hoofdpersoon in een boek willen zijn?").
next(bookworm_individual, s6, "answer_yes", s7ja1).
next(bookworm_individual, s6, "answer_no", s7nee1).
next(bookworm_individual, s6, "answer_dontknow", s7nee1).
next(bookworm_individual, s6, "fail", s7ja1).

move(bookworm_individual, s7ja1, question).
moveConfig(bookworm_individual, s7ja1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_individual, s7ja1, "wie zou je dan willen ontmoeten in het boek?").
next(bookworm_individual, s7ja1, "success", s7ja2).
next(bookworm_individual, s7ja1, "fail", s7ja2).

move(bookworm_individual, s7ja2, say).
text(bookworm_individual,  s7ja2, "Bizar! Misschien ga ik dat boek ooit schrijven.").
next(bookworm_individual,  s7ja2, "true",  s8).

move(bookworm_individual, s7nee1, question).
moveConfig(bookworm_individual, s7nee1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_individual, s7nee1, "wie zou je dan willen ontmoeten in het boek?").
next(bookworm_individual, s7nee1, "success", s7nee2).
next(bookworm_individual, s7nee1, "fail", s7nee2).

move(bookworm_individual, s7nee2, say).
text(bookworm_individual,  s7nee2, "Oh dat snap ik wel.").
next(bookworm_individual,  s7nee2, "true",  s8).

move(bookworm_individual, s8, say).
text(bookworm_individual,  s8, "Robots van de Rommelmarkt is mijn favoriete boek. Ik heb het meegenomen.").
next(bookworm_individual,  s8, "true",  s9).

move(bookworm_individual, s9, say).
text(bookworm_individual,  s9, "Het gaat over een kindje dat een robot koopt op de rommelmarkt. ").
next(bookworm_individual,  s9, "true",  s10).

move(bookworm_individual, s10, say).
text(bookworm_individual,  s10, "En kindje leert de robot dan te lezen en schrijven. Hoe gaaf is dat.").
next(bookworm_individual,  s10, "true",  s11).

move(bookworm_individual, s11, say).
text(bookworm_individual,  s11, "Ik zou nog wel meer boeken over robots willen lezen. ").
next(bookworm_individual,  s11, "true",  s12).

move(bookworm_individual, s12, question).
moveConfig(bookworm_individual, s12, [type=yesno, context='answer_yesno']).
text(bookworm_individual, s12, "Ken jij nog een ander leuk boek waar een robot in voorkomt?").
next(bookworm_individual, s12, "answer_yes", s13ja1).
next(bookworm_individual, s12, "answer_no", s13nee1).
next(bookworm_individual, s12, "answer_dontknow", s13nee1).
next(bookworm_individual, s12, "fail", s13ja1).

move(bookworm_individual, s13ja1, question).
moveConfig(bookworm_individual, s13ja1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_individual, s13ja1, "oh, vertel welke?").
next(bookworm_individual, s13ja1, "success", s13ja2).
next(bookworm_individual, s13ja1, "fail", s13ja2).

move(bookworm_individual, s13ja2, question).
moveConfig(bookworm_individual, s13ja2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(bookworm_individual, s13ja2, "dat klinkt spannend! Vertel me er meer over!").
next(bookworm_individual, s13ja2, "success", s13ja3).
next(bookworm_individual, s13ja2, "fail", s13ja3).

move(bookworm_individual, s13ja3, say).
text(bookworm_individual,  s13ja3, "Bizar!").
next(bookworm_individual,  s13ja3, "true",  s14).

move(bookworm_individual, s13nee1, say).
text(bookworm_individual,  s13nee1, "Dan raad ik de Robot van de Rommelmarkt aan.").
next(bookworm_individual,  s13nee1, "true",  s14).

