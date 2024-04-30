%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 2: hooks and quest for connections                 %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% hook(LLM) == an intriguing observation to create curiosity for the book and anticipation in a child
% quest for book connections(static) = static manipulation to promote active_reading. 

minidialog(hooks_connections, [type=book, function=concluding]).
move(hooks_connections, s1, say).
text(hooks_connections,  s1, "Nu we elkaar een beetje beter hebben leren kennen en ik heb mijn best gedaan om een speciaal boek te vinden dat echt bij je past.").
next(hooks_connections,  s1, "true",  s2).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        hook                                                         %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(hooks_connections, s2, say).
% TODO: replace LLM generated personalized intriguing_observation
% e.g In dit boek zul je iets tegenkomen dat te maken heeft met jouw liefde voor [interest1, bijvoorbeeld: honden/schaatsen/tekenen].
% e.g "I've heard there are many cat in this book, and something very exciting happens to them in the first chapter!"
text(hooks_connections,  s2, "In dit boek vind je dingen die aansluiten bij wat jij leuk en interessant vindt hope ik.").
next(hooks_connections,  s2, "true",  s3).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        quest for book connections                                   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% quest for book connection for active reading
% the intention is to achieve "something to look forward to" and "active reading" framing effect. This "intriguing observation" static.

move(hooks_connections, s3, question).
moveConfig(hooks_connections, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(hooks_connections, s3, "In dit boek zul je meer dingen tegenkomen dat te maken heeft met wat jij leuk en interessant vindt. ").
next(hooks_connections, s3, "true", s4).

move(hooks_connections, s4, say).
text(hooks_connections, s4, "En de volgende keer dat we elkaar zien, zou ik graag horen of je zulke overeenkomsten hebt gevonden.").
%Ik ben benieuwd of je de verbindingen zelf kunt ontdekken!
next(hooks_connections, s4, "true", s6).

move(hooks_connections, s6, say).
text(hooks_connections, s6, "Super! Ik kan niet wachten om te horen wat je van het boek vindt!").
next(hooks_connections, s6, "true", s7).

move(hooks_connections, s7, say).
text(hooks_connections, s7, "Onze tijd is bijna op. Je mag dit boek en je speciale boekenlegger mee naar huis nemen en lekker verder lezen!").
next(hooks_connections, s7, "true", s8).

move(hooks_connections, s8, say).
text(hooks_connections, s8, "Volgende week zien we elkaar weer, en ik ben heel benieuwd wat je van het boek vindt! Ik hoop dat je het met veel plezier zult lezen, zodat we er samen leuk over kunnen praten.").
next(hooks_connections, s8, "true", s9).

move(hooks_connections, s9, say).
text(hooks_connections, s9, "Ik hoop dat je het met veel plezier zult lezen, zodat we er samen leuk over kunnen praten.").
next(hooks_connections, s9, "true", s10).

move(hooks_connections, s10, say).
text(hooks_connections, s10, "Ik wens je veel leesplezier en een leuke dag verder. Tot de volgende keer!").


 