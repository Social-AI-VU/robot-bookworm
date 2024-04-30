%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 2: goodbye                %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% hook(LLM) == an intriguing observation to create curiosity for the book and anticipation in a child
% quest for book connections(static) = static manipulation to promote active_reading. 


move(interests_2, s1, say).
text(interests_2, s1, "Onze tijd is bijna op. Je mag dit boek en je speciale boekenlegger mee naar huis nemen en lekker verder lezen!").
next(interests_2, s1, "true", s2).

move(interests_2, s2, say).
text(interests_2, s2, "Volgende week zien we elkaar weer, en ik ben heel benieuwd wat je van het boek vindt! Ik hoop dat je het met veel plezier zult lezen, zodat we er samen leuk over kunnen praten.").
next(interests_2, s2, "true", s3).

move(interests_2, s3, say).
text(interests_2, s3, "Ik hoop dat je het met veel plezier zult lezen, zodat we er samen leuk over kunnen praten.").
next(interests_2, s3, "true", s4).

move(interests_2, s4, say).
text(interests_2, s4, "Ik wens je veel leesplezier en een leuke dag verder. Tot de volgende keer!").


 