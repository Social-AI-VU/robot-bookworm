%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 2: conclusion                                      %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Two options: static vs inject LLM - generated intriguing observation
% Nu we elkaar een beetje beter hebben leren kennen en ik heb mijn best gedaan om een speciaal boek te vinden dat echt bij je past.
% STATIC: In dit boek vind je dingen die aansluiten bij wat jij leuk en interessant vindt. 
% LLM:    In dit boek zul je iets tegenkomen dat te maken heeft met jouw liefde voor [interest1, bijvoorbeeld: honden/schaatsen/tekenen].
% Ik ben benieuwd of je de verbindingen zelf kunt ontdekken! 
% (In the static version, LLM will still store the connection for followup)
% Ik kijk er naar uit om te horen wat je ervan vindt en naar onze gesprekje volgende keer!"

% In the next two sessions, we will follow up on this question.

minidialog(intriguing_conclusion, [type=book, function=concluding]).
move(intriguing_conclusion, s1, say).
text(intriguing_conclusion,  s1, "Nu we elkaar een beetje beter hebben leren kennen en ik heb mijn best gedaan om een speciaal boek te vinden dat echt bij je past.").
next(intriguing_conclusion,  s1, "true",  s2).

move(intriguing_conclusion, s2, say).
text(intriguing_conclusion,  s2, "In dit boek vind je dingen die aansluiten bij wat jij leuk en interessant vindt hope ik.").
next(intriguing_conclusion,  s2, "true",  s3).

% TODO: LLM generated personalized intriguing_observation
% LLM: In dit boek zul je iets tegenkomen dat te maken heeft met jouw liefde voor [interest1, bijvoorbeeld: honden/schaatsen/tekenen].

% Intriguing observation
% TODO: LLM make an "intriguing observation", to create curiosity and anticipation in a child
% (Kuhu calls this a "hook" :)
% e.g "I've heard there are many cat in this book, and something very exciting happens to them in the first chapter!"

% observation for active reading
% To conclude the session, we  make an observation to promote active_reading. 
% The intention is to achieve "something to look forward to" and "active reading" framing effect". This "intriguing observation" static.

move(intriguing_conclusion, s3, question).
moveConfig(intriguing_conclusion, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(intriguing_conclusion, s3, "In dit boek zul je meer dingen tegenkomen dat te maken heeft met wat jij leuk en interessant vindt. ").
next(intriguing_conclusion, s3, "true", s4).

move(intriguing_conclusion, s4, say).
text(intriguing_conclusion, s4, "En de volgende keer dat we elkaar zien, zou ik graag horen of je zulke overeenkomsten hebt gevonden.").
%Ik ben benieuwd of je de verbindingen zelf kunt ontdekken!
next(intriguing_conclusion, s4, "true", s6).

move(intriguing_conclusion, s6, say).
text(intriguing_conclusion, s6, "Super! Ik kan niet wachten om te horen wat je van het boek vindt!").
next(intriguing_conclusion, s6, "true", s7).

move(intriguing_conclusion, s7, say).
text(intriguing_conclusion, s7, "Onze tijd is bijna op. Je mag dit boek en je speciale boekenlegger mee naar huis nemen en lekker verder lezen!").
next(intriguing_conclusion, s7, "true", s8).

move(intriguing_conclusion, s8, say).
text(intriguing_conclusion, s8, "Volgende week zien we elkaar weer, en ik ben heel benieuwd wat je van het boek vindt! Ik hoop dat je het met veel plezier zult lezen, zodat we er samen leuk over kunnen praten.").
next(intriguing_conclusion, s8, "true", s9).

move(intriguing_conclusion, s9, say).
text(intriguing_conclusion, s9, "Ik hoop dat je het met veel plezier zult lezen, zodat we er samen leuk over kunnen praten.").
next(intriguing_conclusion, s9, "true", s10).

move(intriguing_conclusion, s10, say).
text(intriguing_conclusion, s10, "Ik wens je veel leesplezier en een leuke dag verder. Tot de volgende keer!").


 