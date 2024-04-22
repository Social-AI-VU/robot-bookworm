%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Session 3: here we are combining hard coded conversation with LLM generated content                     %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(connective_chat, [type=book, function=chat]).
move(connective_chat, s1, say).
text(connective_chat,  s1, "Start connective chat to bridge between the book handover and reading strategy discussion.").
next(connective_chat,  s1, "true",  s2).

move(connective_chat, s2, say).
text(connective_chat, s2, "End chat, transition to other reading strategies.").

%% Explanation of this code:
%% Once you pull the repo - look into settings.pl. 
%  userId('999'), which identifies the participant

%% Associated with this user, we store various data like dialoghistory, entry->generated_dialogs, interactant and so on.
%% In redis, the user (in our case, user is the participant) is called "interactant" 
%% and in redis, "user" refers to the robot or anothe device whic hused the memory;)

%%  Redis %%

%%  So in Redis, under this "user 999" we will find:

%%  entry_type:generated_dialogs

%% open_question == Wat vind jij zo leuk aan paarden?

%% response == Facinerend

%% minidialog_template_id == placeholder_1

%% observation ==  Weetje wat me opgevallen is? Charlie houdt net zoals jij 

%% These values are available to goal, and we use them to fill in placeholders in the template

%% Now, for a new interaction, lets change the participant to userId('421')
%% Once we start the interaction, if participant '421' does not yet exist in redis -
%% a new entry is created.