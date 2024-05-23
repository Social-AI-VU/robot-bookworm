%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 4  - connections summary   LLM                     %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Final discussion on the connections the child identified between themselves and the book. 
% This part of the dialogue involves the child sharing any personal connections they've discovered while reading. 
% Following this, the robot will share its insights on why this particular book was chosen for the child, 
% highlighting the connections it believed existed between the child's interests and the themes or characters of the book.

% "Now that you read more, had you noticed more connections between your own interests and the content of the book?"
% .. "Cool. Now, let me see (revisit) what connections I myself made when I was picking this book up for you. 
% There were cats and you like cats etc.. (hopefully, something more creative LLM will come up with)"

 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 4  - Connections Summary (LLM)                     %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%% Initial setup and introduction to the connection summary
minidialog(connections_summary, [type=placeholder]).
move(connections_summary, s1, say).
text(connections_summary, s1, "We hebben het al gehad over zoveel leuke dingen in ons boek!").
next(connections_summary, s1, "true", s2).

move(connections_summary, s2, question).
moveConfig(connections_summary, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(connections_summary, s2, "Nu je meer van het boek hebt gelezen, heb je dan meer verbindingen gezien tussen wat je leuk vindt en wat er in het boek gebeurt?").
next(connections_summary, s2, "success", s3).
next(connections_summary, s2, "fail", s3).

move(connections_summary, s3, say).
text(connections_summary, s3, "Dat is interessant! Het is altijd bijzonder om te zien hoe een verhaal kan aansluiten bij onze eigen interesses.").
next(connections_summary, s3, "true", s4).

move(connections_summary, s4, say).
text(connections_summary, s4, "Laat me eens kijken welke verbindingen ik zelf had bedacht toen ik dit boek voor jou uitkoos.").
next(connections_summary, s4, "true", s5).

move(connections_summary, s5, say).
placeholder_text(connections_summary, s5, llm_connections_summary).
next(connections_summary,  s5, "true",  s6).

%%% Asking the child's opinion on these connections
move(connections_summary, s6, question).
moveConfig(connections_summary, s6, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(connections_summary, s6, "Wat denk je van de verbindingen die ik zag : lijken die een beetje op wat jij had ontdekt?").
next(connections_summary, s6, "success", s7).
next(connections_summary, s6, "fail", s7).

%%% Reflecting on the child's response
move(connections_summary, s7, say).
text(connections_summary, s7, "Dat is echt interessant om te horen! Het is mooi om te zien hoe jouw beleving van het boek zich ontwikkelt."). 
next(connections_summary, s7, "true", s8).

 