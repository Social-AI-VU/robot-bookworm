%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% experiment_g                                %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Robot's Introduction %

% Open end question
%move(robospelen_1_coach, s7ja2, question).
%moveConfig(robospelen_1_coach, s7ja2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=waarom_coach_leuk_idee]).
%text(robospelen_1_coach, s7ja2, "Waarom lijkt je dat een leuk idee?").
%next(robospelen_1_coach, s7ja2, "success", s7ja3).
%next(robospelen_1_coach, s7ja2, "fail", s7ja3).

minidialog(experiment_g, [type=functional, function=creation]).

move(experiment_g, s1, question).
moveConfig(experiment_g, s1, [type=input, context='favorite_sports', fast=yes, options=['hockey', 'voetbal', 'turnen', 'tennis', 'klimmen'], defaultAnswer='voetbal']).
text(experiment_g, s1, "Wat is jouw favorite sport?").
next(experiment_g, s1, 'success', s2).
next(experiment_g, s1, 'fail', s2f).

move(experiment_g, s2, say).
text(experiment_g, s2, "Ik vind %experiment_g_s1% ook heel leuk!").
next(experiment_g,  s2, "true",  s3).

move(experiment_g, s2f, say).
text(experiment_g, s2f, "Mijn favorite sport is %experiment_g_s2%.").
next(experiment_g,  s2f, "true",  s3).

move(experiment_g, s3, question).
moveConfig(experiment_g, s3, [type=yesno, context='answer_yesno']).
text(experiment_g, s3, "Hou je van chocola?").
next(experiment_g, s3, 'answer_yes', s3y).
next(experiment_g, s3, 'answer_no', s3n).
next(experiment_g, s3, 'answer_dontknow', s3d).
next(experiment_g, s3, 'fail', s3f).

move(experiment_g, s3y, say).
text(experiment_g, s3y, "Ik houd ook van chocola!").
%
move(experiment_g, s3n, say).
text(experiment_g, s3n, "Ik vind chocola ook vies!").
%
move(experiment_g, s3d, say).
text(experiment_g, s3d, "Ik vind het ook een lastige keuze").
%
move(experiment_g, s3f, say).
text(experiment_g, s3f, "Oke.").
%
%next(experiment_g,  s11, "true",  s1a).

% Processing Child's response %
move(experiment_g, s8, question).
moveConfig(experiment_g, s8, [type=yesno, context='answer_yesno']).
moveConfig(experiment_g, s8, [type=input, context='child_enjoy_jokes']).
text(experiment_g, s8, "Ik ben hier om je aan het lachen te maken en je op te vrolijken. Ik heb geleerd dat kinderen vaak van grappen houden. Laten we samen plezier hebben en kijken of ik je met wat grappen kan laten lachen! Hou jij ook van grapjes?").
next(experiment_g, s8, 'success', s9).

% Processing Child's response %
move(experiment_g, s9, question).
moveConfig(experiment_g, s9, [type=input, context='joke_approval']).
text(experiment_g, s9, "Ik heb een paar grappen voorbereid die ik met je wil delen. Mag ik beginnen door mijn grappen met je te delen?").
next(experiment_g, s9, 'success', s10).


