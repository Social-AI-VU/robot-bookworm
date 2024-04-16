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

minidialog(intriguing_conclusion, [type=book, function=finilizing]).
move(intriguing_conclusion, s1, say).
text(intriguing_conclusion,  s1, "Nu we elkaar een beetje beter hebben leren kennen en ik heb mijn best gedaan om een speciaal boek te vinden dat echt bij je past.").
next(intriguing_conclusion,  s1, "true",  s2).

move(intriguing_conclusion, s2, say).
text(intriguing_conclusion,  s2, "In dit boek vind je dingen die aansluiten bij wat jij leuk en interessant vindt hope ik.").
next(intriguing_conclusion,  s2, "true",  s3).

% TODO: LLM generated personalized intriguing_observation
% LLM: In dit boek zul je iets tegenkomen dat te maken heeft met jouw liefde voor [interest1, bijvoorbeeld: honden/schaatsen/tekenen].

move(intriguing_conclusion, s3, question).
moveConfig(intriguing_conclusion, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(intriguing_conclusion, s3, "So while you read, I would like you to hunt for those connections between events or characters in the book -  and your own interests.").
next(intriguing_conclusion, s3, "true", s4).

move(intriguing_conclusion, s4, say).
text(intriguing_conclusion, s4, "En de volgende keer dat we elkaar zien, zou ik graag horen of je zulke overeenkomsten hebt gevonden.").
next(intriguing_conclusion, s4, "true", s5).

move(intriguing_conclusion, s5, question).
moveConfig(intriguing_conclusion, s5, [type=yesno, context='answer_yesno']).
text(intriguing_conclusion, s5, "Lijkt je dat een goed idee? Zullen we dit plan volgen als je het boek leest?").
next(intriguing_conclusion, s5, "answer_yes", s6).
next(intriguing_conclusion, s5, "answer_no", s6_no).
next(intriguing_conclusion, s5, "answer_dontknow", s6_no).  % Assuming 'don't know' should be handled as a 'no'
next(intriguing_conclusion, s5, "fail", s6_no).

% Yes Response
move(intriguing_conclusion, s6, say).
text(intriguing_conclusion, s6, "Super! Ik kan niet wachten om te horen wat je ervan vindt en om onze gesprekken voort te zetten de volgende keer!").
next(intriguing_conclusion, s6, "true", s7).

% No and Don't Know Response
move(intriguing_conclusion, s6_no, say).
text(intriguing_conclusion, s6_no, "Dat is oké, we vinden wel een manier die beter bij jou past. Misschien kun je het boek op je eigen manier verkennen en ons verrassen met wat je vindt!").
next(intriguing_conclusion, s6_no, "true", s7).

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


 