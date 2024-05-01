%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 2: goodbye_2                %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(goodbye_2, [type=book, function=goodbye]).

move(goodbye_2, s1, say).
text(goodbye_2, s1, "Onze tijd is bijna op. Je mag dit boek en je speciale boekenlegger mee naar huis nemen en lekker verder lezen!").
next(goodbye_2, s1, "true", s2).

move(goodbye_2, s2, say).
text(goodbye_2, s2, "Volgende week zien we elkaar weer, en ik ben heel benieuwd wat je van het boek vindt!").
next(goodbye_2, s2, "true", s3).

move(goodbye_2, s3, say).
text(goodbye_2, s3, "Ik hoop dat je het met veel plezier zult lezen, zodat we er samen leuk over kunnen praten.").
next(goodbye_2, s3, "true", s4).

move(goodbye_2, s4, say).
text(goodbye_2, s4, "Ik wens je veel leesplezier en een leuke dag verder. Tot de volgende keer!").


 