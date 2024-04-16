%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		    Templates: questions		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%% Explanation  %%%
% There are three main types of questions: yesno, openend, and input.

% Yesno
% There are four (answer) options: answer_yes, answer_no, answer_dontknow and fail.
% answer_yes corresponds to all kinds of affirmative statements, for example, yes, yeah, sure, etc.
% answer_no and answer_dontknow map to negative or unsure responses respectively.
% Make sure there are paths for each of these options.
% You can point two or more of the answer options to the same follow-up move.
% umVariable is an optional parameter to save the answer with a specific key.
% by default the answer is stored (also for input questions) with the following key: minidialogid_moveid. In this case that is example_yesno_s1.
move(example_yesno, s1, question).
moveConfig(example_yesno, s1, [type=yesno, context='answer_yesno', umVariable='likes_chocolate']).
text(example_yesno, s1, "Hou je van chocola?").
next(example_yesno, s1, 'answer_yes', s2y).
next(example_yesno, s1, 'answer_no', s2n).
next(example_yesno, s1, 'answer_dontknow', s2d).
next(example_yesno, s1, 'fail', s2f).

move(example_yesno, s2y, say).
text(example_yesno, s2y, "Ik houd ook van chocola!").

move(example_yesno, s2n, say).
text(example_yesno, s2n, "Ik vind chocola ook vies!").

move(example_yesno, s2d, say).
text(example_yesno, s2d, "Ik vind het ook een lastige keuze").

move(example_yesno, s2f, say).
text(example_yesno, s2f, "Oke.").

%openend
% User can give any answer. The max listening windows is approx. 10 seconds.
% The robot waits until the user is done talking or when 10 seconds expire.
% Any answer will result in success. No (registered) answer results in a fail.
% The transcripts are stored persistently in memory, but are not directly usable during the rest of the conversation
move(example_open, s1, question).
moveConfig(example_open, s1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(example_open, s1, "Waarom is een paard je lievelingsdier?").
next(example_open, s1, "success", s2).
next(example_open, s1, "fail", s2).

move(example_open, s2, say).
text(example_open, s2, "Bizar!").

%input
% The goal of an input question is to retrieve a single entity from an answer.
% Questions should be phrased to make clear what the answer range is.
% This can for example a multiple-choice question, for example, "Would you rather go left, right, or straight?" (example_input_2)
% Or a pseudo-open question, for example, "What is you favorite animal?". (example_input_1 and example_input_2)
% Users can give any answer as long as it contains a entity from a prespecified list of entities in dialogflow (not to be confused with the limited options list in the moveConfig).
% More instructions (although not perfect nor complete) on how to specify an intent in dialogflow:
% https://socialrobotics.atlassian.net/wiki/spaces/CBSR/pages/2057371661/Dialogflow+-+restructured#Setting-up-the-agent
%
% The developer has to specify the following parameters
% context: dialogflow context
% options: list of (estimated) most popular answers that is used in the recognition and repair pipeline.
% (optional) umVariable: key for key-value pair that stores the extracted entity.
% The umVariable can subsequently be used as a text attribute. For example in a follow up question, "Waarom wil je een %beroep_van_kind% worden?"
%
% There are two ways the conversation can be continued.
% 1) via success (a valid entity was recognized) of fail (no valid entity was recognized). See example_input_1.
% 2) Responding to a specific answer. See example_input_2 and example_input_3.
move(example_input_1, s1, question).
moveConfig(example_input_1, s1, [type=input, context="professions", options=['Dokter', 'Politieagent', 'Influencer', 'Voetballer', 'Leraar', 'Kunstenaar'], fast=yes, umVariable=beroep_van_kind]).
text(example_input_1, s1, "Wat wil jij later worden?").
next(example_input_1, s1, "success", s2).
next(example_input_1, s1, "fail", s2f). 

move(example_input_2, s1, question).
moveConfig(example_input_1, s1, [type=input, context="richting", options=['linksaf', 'rechtsaf', 'rechtdoor'], fast=yes, umVariable=richting_in_route]).
text(example_input_2, s1, "Wil je liever linksaf, rechtsaf, of rechtdoor?"). %Note: in your dialogflow entity you can specify synonims. For example, 'links' and 'rechts' are synonyms for 'linksaf' en 'rechtsaf' respectively.
next(example_input_2, s1, "linksaf", s2links).
next(example_input_2, s1, "rechtsaf", s2rechts).
next(example_input_2, s1, "rechtdoor", s2rechtdoor).
next(example_input_2, s1, "fail", s2f).

move(example_input_3, s1, question).
moveConfig(example_input_1, s1, [type=input, context="animals", options=['Hond', 'Kat', 'Tijger', 'Dolfijn', 'Paard'], fast=yes, umVariable=lievelingsdier]).
text(example_input_3, s1, "Wil je liever linksaf, rechtsaf, of rechtdoor"). %Here you want to use plural synonyms, where you pick a baseform and consistently stick to it. For example, paarden is a synonim (in dialogflow) for paard. All the references in the text are in singular form. For example, "Waarom is een %lievelingsdier% je lievelingsdier?"
next(example_input_3, s1, "hond", s2hond).
next(example_input_3, s1, "kat", s2kat).
next(example_input_3, s1, "_others", s2rest). % use _others to indicate all the other answers
next(example_input_3, s1, "fail", s2f).


