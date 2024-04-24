%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	   Session 1: Shared general minidialogs           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Greeting			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(first_intro, [type=functional, function=greeting]).
move(first_intro, s1, say).
text(first_intro, s1, "Hoi! Wat leuk dat je er bent!").
anim(first_intro, s1, file, "resources/gestures/wave1.json").
next(first_intro, s1, "true", s2).

move(first_intro, s2, say).
text(first_intro, s2, "Volgens mij hebben wij elkaar al eens eerder gezien in de klas.").
next(first_intro, s2, "true", s3).

move(first_intro, s3, say).
text(first_intro, s3, "Maar leuk om je nu echt te kunnen spreken.").
next(first_intro, s3, "true", s4).

move(first_intro, s4, say).
text(first_intro, s4, "Zoals je weet heet ik %robot_name%.").
next(first_intro, s4, "true", s5).

move(first_intro, s5, say).
moveConfig(first_intro, s5, [waitTimer=5000]).
text(first_intro, s5, "Hoe heet jij?").
next(first_intro, s5, "true", s6).

move(first_intro, s6, say).
text(first_intro, s6, "Aangenaam %first_name%!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Tutorial			   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(tutorial, [type=functional, function=tutorial]).
move(tutorial, s1, say).
text(tutorial,  s1, "Ik zal eerst uitleggen hoe je met mij kunt praten.").
next(tutorial,  s1, "true",  s2).

move(tutorial, s2, say).
text(tutorial,  s2, "Ik kan je alleen verstaan, nadat ik een vraag heb gesteld. \pau=400\ ").
next(tutorial,  s2, "true",  s3).

move(tutorial, s3, say).
text(tutorial,  s3, "Als je antwoord geeft doe dat dan luid en duidelijk.").
next(tutorial,  s3, "true",  s4).

move(tutorial, s4, say).
text(tutorial,  s4, "En wees niet te snel, anders mis ik het misschien. \pau=500\ ").
next(tutorial,  s4, "true",  s5).

move(tutorial, s5, say).
text(tutorial,  s5, "Laten we dat een keer oefenen.").
next(tutorial,  s5, "true",  s6).

move(tutorial, s6, question).
moveConfig(tutorial, s6, [type=quiz, context='color', inputModality=[speech=2], options=['groen'], correctAnswer=['groen']]).
leds(tutorial, s6, direct, ["FaceLeds"], ["groen"]).
text(tutorial, s6, "Welke kleuren zijn mijn ogen nu?").
next(tutorial, s6, 'correct', s6cor).
next(tutorial, s6, 'incorrect', s6incor).
next(tutorial, s6, 'fail', s6f).

move(tutorial, s6cor, say).
text(tutorial,  s6cor, "Goed gezien en goed geantwoord.").
next(tutorial,  s6cor, "true",  s7).

move(tutorial, s6incor, say).
text(tutorial,  s6incor, "Ik wou dat mijn ogen %tutorial_s6% waren. Het belangrijkste is dat ik je goed kon verstaan.").
next(tutorial,  s6incor, "true",  s7).

move(tutorial, s6f, say).
text(tutorial,  s6f, "Denk er aan niet te snel antwoord te geven. En lekker luid en duidelijk te praten.").
next(tutorial,  s6f, "true",  s7).

move(tutorial, s7, say).
text(tutorial,  s7, "Mijn ogen worden nu altijd groen als ik luister.").
leds(tutorial,  s7, reset).
next(tutorial,  s7, "true",  s8).

move(tutorial, s8, say).
text(tutorial,  s8, "Zie je trouwens die twee donker grijze balkjes aan de voorkant van mijn voeten? Dat zijn mijn tenen.").
next(tutorial,  s8, "true",  s9).

move(tutorial, s9, say).
text(tutorial,  s9, "En mijn grijze tenen zijn knopjes.").
next(tutorial,  s9, "true",  s10).

move(tutorial, s10, say).
moveConfig(tutorial, s10, [eventListener=['links'='RightBumperPressed', 'rechts'='LeftBumperPressed']]).
text(tutorial,  s10, "Toemaar, druk er maar eentje in.").
next(tutorial,  s10, "links",  s11).
next(tutorial,  s10, "rechts",  s11).

move(tutorial, s11, say).
text(tutorial,  s11, "Goed gedaan.").
next(tutorial,  s11, "true",  s12).

move(tutorial, s12, say).
text(tutorial,  s12, "Ik denk dat we alles onder de knie hebben.").
next(tutorial,  s12, "true",  s13).

move(tutorial, s13, question).
moveConfig(tutorial, s13, [type=yesno, context='answer_yesno']).
text(tutorial, s13, "Heb je nog vragen?").
next(tutorial, s13, 'answer_yes', s14y).
next(tutorial, s13, 'answer_no', s15).
next(tutorial, s13, 'answer_dontknow', s14y).
next(tutorial, s13, 'fail', s14y).

move(tutorial, s14y, say).
moveConfig(tutorial, s14y, [eventListener=['true'='FrontTactilTouched']]).
text(tutorial,  s14y, "%operator_name%, kun je even helpen?").
next(tutorial,  s14y, "true",  s15).

move(tutorial, s15, say).
text(tutorial,  s15, "Top, laten we verder gaan").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	            Interest: Sports	   		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(interest_sports, [type=chitchat, theme=interest, topic=sports]).

move(interest_sports, s1, say).
text(interest_sports, s1, "Weet je wat ik me wel eens afvraag?").
next(interest_sports, s1, "true", s2).

move(interest_sports, s2, say).
text(interest_sports, s2, "Of ik een sportrobot zou kunnen zijn.").
next(interest_sports, s2, "true", s3).

move(interest_sports, s3, question).
moveConfig(interest_sports, s3, [type=yesno, context='answer_yesno', topics=[answer_yes=['sport']], umVariable=interest_plays_sport]).
text(interest_sports, s3, "Speel jij een sport?").
next(interest_sports, s3, "answer_yes", s4ja1).
next(interest_sports, s3, "answer_no", s4nee1).
next(interest_sports, s3, "answer_dontknow", s4nee1).
next(interest_sports, s3, "fail", s4nee1).

move(interest_sports, s4ja1, question).
moveConfig(interest_sports, s4ja1, [type=input, context="sports", options=['Voetbal', 'Hockey', 'Zwemmen', 'Dansen', 'Judo'], fast=yes, umVariable=interest_sports_value]).
text(interest_sports, s4ja1, "Welke sport doe je dan?").
next(interest_sports, s4ja1, "success", s4wel_sport1).
next(interest_sports, s4ja1, "fail", s4wel_sport_21).

move(interest_sports, s4nee1, question).
moveConfig(interest_sports, s4nee1, [type=yesno, context='answer_yesno', umVariable=interest_intersted_in_sports]).
text(interest_sports, s4nee1, "Ben je wel geïnteresseerd in sport").
next(interest_sports, s4nee1, "answer_yes", s4interesse1).
next(interest_sports, s4nee1, "answer_no", s4geen_sport1).
next(interest_sports, s4nee1, "answer_dontknow", s4geen_sport1).
next(interest_sports, s4nee1, "fail", s4geen_sport1).

move(interest_sports, s4interesse1, question).
moveConfig(interest_sports, s4interesse1, [type=input, context="sports", options=['Voetbal', 'Hockey', 'Zwemmen', 'Dansen', 'Judo'], fast=yes, umVariable=interest_sports_value]).
text(interest_sports, s4interesse1, "Welke sport zou je wel eens willen doen?").
next(interest_sports, s4interesse1, "success", s4wel_sport1).
next(interest_sports, s4interesse1, "fail", s4wel_sport_21).

move(interest_sports, s4wel_sport1, say).
text(interest_sports, s4wel_sport1, "Wauw, %interest_sports_value%!").
next(interest_sports, s4wel_sport1, "true", s4wel_sport_21).

move(interest_sports, s4wel_sport_21, say).
text(interest_sports, s4wel_sport_21, "Misschien is het ook wel iets voor mij.").
next(interest_sports, s4wel_sport_21, "true", s4wel_sport_22).

move(interest_sports, s4wel_sport_22, question).
moveConfig(interest_sports, s4wel_sport_22, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=interest_sports_motivation]).
text(interest_sports, s4wel_sport_22, "Wat vind jij er zo leuk aan?").
next(interest_sports, s4wel_sport_22, "success", s4wel_sport_23).
next(interest_sports, s4wel_sport_22, "fail", s4wel_sport_23).

move(interest_sports, s4wel_sport_23, say).
text(interest_sports, s4wel_sport_23, "Klinkt erg gaaf, als ik dat zo hoor!").
next(interest_sports, s4wel_sport_23, "true", s5).

move(interest_sports, s4geen_sport1, say).
text(interest_sports, s4geen_sport1, "Dat snap ik helemaal. Ik ben er ook niet zo goed in.").
next(interest_sports, s4geen_sport1, "true", s4geen_sport2).

move(interest_sports, s4geen_sport2, say).
text(interest_sports, s4geen_sport2, "Voor ons zijn er een hoop andere leuke dingen om te doen.").

move(interest_sports, s5, say).
text(interest_sports, s5, "Soms kijk ik uit het raam en denk ik aan later.").
next(interest_sports, s5, "true", s6).

move(interest_sports, s6, say).
text(interest_sports, s6, "Soms kijk ik uit het raam en zie ik mezelf als sportrobot.").
next(interest_sports, s6, "true", s7).

move(interest_sports, s7, question).
moveConfig(interest_sports, s7, [type=yesno, context='answer_yesno']).
text(interest_sports, s7, "Denk je dat ik een goede sportrobot kan worden?").
next(interest_sports, s7, "answer_yes", s8ja1).
next(interest_sports, s7, "answer_no", s8nee1).
next(interest_sports, s7, "answer_dontknow", s8nee1).
next(interest_sports, s7, "fail", s8nee1).

move(interest_sports, s8nee1, say).
text(interest_sports, s8nee1, "humhum, dan zal ik er nog eens beter over nadenken.").

move(interest_sports, s8ja1, say).
text(interest_sports, s8ja1, "Wat lief van je!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	            Interest: Animals	   		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(interest_animals, [type=chitchat, theme=interest, topic=animals]).

move(interest_animals, s1, say).
text(interest_animals, s1, "Trouwens").
next(interest_animals, s1, "true", s2).

move(interest_animals, s2, question).
moveConfig(interest_animals, s2, [type=yesno, context='answer_yesno', umVariable=interest_animal_has_pet]).
text(interest_animals, s2, "Heb jij een huisdier?").
next(interest_animals, s2, "answer_yes", s3ja).
next(interest_animals, s2, "answer_no", s3nee).
next(interest_animals, s2, "answer_dontknow", s3dontknow).
next(interest_animals, s2, "fail", s3dontknow).

move(interest_animals, s3nee, say).
text(interest_animals, s3nee, "Ik ook niet.").
next(interest_animals, s3nee, "true", s4nee).

move(interest_animals, s3dontknow, say).
text(interest_animals, s3dontknow, "Ik heb geen huisdier.").
next(interest_animals, s3dontknow, "true", s4nee).

move(interest_animals, s3ja, say).
text(interest_animals, s3ja, "Bizar leuk!").
next(interest_animals, s3ja, "true", s4ja).

move(interest_animals, s4ja, question).
moveConfig(interest_animals, s4ja, [type=input, context="integer", options=[1, '2', 'meer dan 2', 0], fast=yes, umVariable=interest_animal_pet_amount]).
text(interest_animals, s4ja, "Hoeveel huisdieren heb je?").
next(interest_animals, s4ja, 0, s3dontknow).
next(interest_animals, s4ja, 1, s5een).
next(interest_animals, s4ja, "_others", s5meer).
next(interest_animals, s4ja, "fail", s3dontknow).

move(interest_animals, s5een, say).
text(interest_animals, s5een, "Eentje, top!").
next(interest_animals, s5een, "true", s6een).

move(interest_animals, s6een, question).
moveConfig(interest_animals, s6een, [type=input, context="animals", options=['hond', 'kat', 'konijn', 'cavia', 'vogel', 'slang'], fas=yes, umVariable=interest_animal_pet_value]).
text(interest_animals, s6een, "En wat voor soort huisdier heb je?").
next(interest_animals, s6een, "success", s7een).
next(interest_animals, s6een, "fail", s10).

move(interest_animals, s7een, say).
text(interest_animals, s7een, "Een %interest_animal_pet_value% lijkt me ook een leuk huisdier.").
next(interest_animals, s7een, "true", s8een).

move(interest_animals, s8een, question).
moveConfig(interest_animals, s8een, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=interest_animal_pet_name]).
text(interest_animals, s8een, "Hoe heet je %interest_animal_pet_value%?").
next(interest_animals, s8een, "success", s9een).
next(interest_animals, s8een, "fail", s10).

move(interest_animals, s9een, say).
text(interest_animals, s9een, "Wat een leuke naam! Als ik ooit een %interest_animal_pet_value% krijg, noem ik hem ook zo.").
next(interest_animals, s9een, "true", s10).

move(interest_animals, s5meer, say).
text(interest_animals, s5meer, "Wow!").
next(interest_animals, s5meer, "true", s6meer).

move(interest_animals, s6meer, question).
moveConfig(interest_animals, s6meer, [type=input, context="animals_list", options=['hond', 'kat', 'konijn', 'cavia', 'vogel', 'slang'], umVariable=interest_animal_pet_value_list]).
text(interest_animals, s6meer, "Wat voor dieren heb je dan?").
next(interest_animals, s6meer, "success", s7meer).
next(interest_animals, s6meer, "fail", s10).

move(interest_animals, s7meer, say).
text(interest_animals, s7meer, "Bizar!").
next(interest_animals, s7meer, "true", s8meer).

move(interest_animals, s8meer, question).
moveConfig(interest_animals, s8meer, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=interest_animal_pet_name_list]).
text(interest_animals, s8meer, "Hoe heten ze allemaal dan?").
next(interest_animals, s8meer, "success", s9meer).
next(interest_animals, s8meer, "fail", s10).

move(interest_animals, s9meer, say).
text(interest_animals, s9meer, "Wat een boeiende namen zeg!").
next(interest_animals, s9meer, "true", s10).

move(interest_animals, s4nee, question).
moveConfig(interest_animals, s4nee, [type=yesno, context='answer_yesno', umVariable=interest_animal_likes]).
text(interest_animals, s4nee, "Hou je eigenlijk van dieren, of toch niet?").
next(interest_animals, s4nee, "answer_yes", s5likes).
next(interest_animals, s4nee, "answer_no", s5nolikes).
next(interest_animals, s4nee, "answer_dontknow", s5nolikes).
next(interest_animals, s4nee, "fail", s10).

move(interest_animals, s5likes, say).
text(interest_animals, s5likes, "Dieren zijn ook leuk!").
next(interest_animals, s5likes, "true", s6likes).

move(interest_animals, s6likes, question).
moveConfig(interest_animals, s6likes, [type=input, context="animals", options=['olifant', 'tijger', 'panda', 'dolfijn', 'adelaar'], fast=yes, umVariable=interest_animal_favorite]).
text(interest_animals, s6likes, "Wat is je lievelingsdier?").
next(interest_animals, s6likes, "success", s7likes).
next(interest_animals, s6likes, "fail", s10).

move(interest_animals, s7likes, say).
text(interest_animals, s7likes, "Bizar!").
next(interest_animals, s7likes, "true", s8likes).

move(interest_animals, s8likes, question).
moveConfig(interest_animals, s8likes, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=interest_animal_favorite_motivation]).
text(interest_animals, s8likes, "Wat vind je leuk aan een %interest_animal_favorite%?").
next(interest_animals, s8likes, "success", s9likes).
next(interest_animals, s8likes, "fail", s10).

move(interest_animals, s9likes, say).
text(interest_animals, s9likes, "Dat snap ik helemaal.").
next(interest_animals, s9likes, "true", s10).

move(interest_animals, s5nolikes, say).
text(interest_animals, s5nolikes, "Dat is natuurlijk ook dikke prima.").
next(interest_animals, s5nolikes, "true", s10).

move(interest_animals, s10, say).
text(interest_animals, s10, "Ik zou heel graag een hond willen.").
next(interest_animals, s10, "true", s11).

move(interest_animals, s11, say).
text(interest_animals, s11, "Honden zijn supergoed in mensen helpen.").
next(interest_animals, s11, "true", s12).

move(interest_animals, s12, say).
text(interest_animals, s12, "Van mijn hond zou ik van alles over mensen kunnen leren.").
next(interest_animals, s12, "true", s13).

move(interest_animals, s13, say).
text(interest_animals, s13, "Ook als jij niet in de buurt bent om mee te praten!").



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	         Create secret handshake   		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(secret_handshake_maken, [type=functional, function=greeting]).

move(secret_handshake_maken, s1, say).
text(secret_handshake_maken, s1, "Het is bijna tijd om te gaan").
next(secret_handshake_maken, s1, "true", s2).

move(secret_handshake_maken, s2, say).
text(secret_handshake_maken, s2, "Ik heb gezien dat volwassenen elkaar een hand geven als ze elkaar ontmoeten en gedag zeggen.").
next(secret_handshake_maken, s2, "true", s3).

move(secret_handshake_maken, s3, say).
text(secret_handshake_maken, s3, "Maar dat lijkt me eigenlijk een beetje saai.").
next(secret_handshake_maken, s3, "true", s4).

move(secret_handshake_maken, s4, say).
text(secret_handshake_maken, s4, "Iedereen geeft elkaar al een hand.").
next(secret_handshake_maken, s4, "true", s5).

move(secret_handshake_maken, s5, say).
text(secret_handshake_maken, s5, "Laten wij onze eigen geheime begroeting bedenken!").
next(secret_handshake_maken, s5, "true", s6).

move(secret_handshake_maken, s6, say).
text(secret_handshake_maken, s6, "De begroeting bestaat uit een liedje en een beweging").
next(secret_handshake_maken, s6, "true", s7).

move(secret_handshake_maken, s7, say).
text(secret_handshake_maken, s7, "Ik heb alleen nog geen leuk liedje.").
next(secret_handshake_maken, s7, "true", s8).

move(secret_handshake_maken, s8, say).
text(secret_handshake_maken, s8, "Wacht, ik download er wel eventjes twee").
leds(secret_handshake_maken, s8, direct, "eyes", "rotate", ['blue'], 500).
next(secret_handshake_maken, s8, "true", s9).

move(secret_handshake_maken, s9, say).
text(secret_handshake_maken, s9, "Mag jij zo kiezen welke je de leukste vind").
next(secret_handshake_maken, s9, "true", s10).

move(secret_handshake_maken, s10, say).
text(secret_handshake_maken, s10, "klaar").
leds(secret_handshake_maken, s10, reset).
next(secret_handshake_maken, s10, "true", s11).

move(secret_handshake_maken, s11, say).
text(secret_handshake_maken, s11, "Dit is de eerste").
next(secret_handshake_maken, s11, "true", s12).

move(secret_handshake_maken, s12, say).
audio(secret_handshake_maken, s12, file, "resources/sounds/song_fireball.wav").
next(secret_handshake_maken, s12, "true", s13).

move(secret_handshake_maken, s13, say).
text(secret_handshake_maken, s13, "Dit is de tweede").
next(secret_handshake_maken, s13, "true", s14).

move(secret_handshake_maken, s14, say).
audio(secret_handshake_maken, s14, file, "resources/sounds/song_kungfu.wav").
next(secret_handshake_maken, s14, "true", s15).

move(secret_handshake_maken, s15, question).
moveConfig(secret_handshake_maken, s15, [type=input, context="involvement_which_option_or_robot", options=['eerste', 'tweede', 'ik'], fast=yes, umVariable=keuze_liedje_handshake]).
text(secret_handshake_maken, s15, "Vind je het eerste of tweede liedje leuker, of zal ik kiezen?").
next(secret_handshake_maken, s15, "eerste", s16eerste1).
next(secret_handshake_maken, s15, "tweede", s16tweede1).
next(secret_handshake_maken, s15, "ik", s16robot1).
next(secret_handshake_maken, s15, "fail", s16fail1).

move(secret_handshake_maken, s16eerste1, say).
text(secret_handshake_maken, s16eerste1, "Het eerste liedje, die was leuk hè").
save_sound(secret_handshake_maken, s16eerste1, handshake_sound, "resources/sounds/song_fireball.wav").
next(secret_handshake_maken, s16eerste1, "true", s17).

move(secret_handshake_maken, s16tweede1, say).
text(secret_handshake_maken, s16tweede1, "Het tweede liedje, die was leuk hè").
save_sound(secret_handshake_maken, s16tweede1, handshake_sound, "resources/sounds/song_kungfu.wav").
next(secret_handshake_maken, s16tweede1, "true", s17).

move(secret_handshake_maken, s16robot1, say).
text(secret_handshake_maken, s16robot1, "Het eerste liedje vond ik het leukst, dus die heb ik gekozen").
save_sound(secret_handshake_maken, s16robot1, handshake_sound, "resources/sounds/song_fireball.wav").
next(secret_handshake_maken, s16robot1, "true", s17).

move(secret_handshake_maken, s16fail1, say).
text(secret_handshake_maken, s16fail1, "Ik heb even gemist wat je zei, sorry. Laten we voor het eerste liedje gaan.").
save_sound(secret_handshake_maken, s16fail1, handshake_sound, "resources/sounds/song_fireball.wav").
next(secret_handshake_maken, s16fail1, "true", s17).

move(secret_handshake_maken, s17, say).
text(secret_handshake_maken, s17, "En dan nu de beweging").
next(secret_handshake_maken, s17, "true", s18).

move(secret_handshake_maken, s18, say).
text(secret_handshake_maken, s18, "Je mag zo mijn armen vastpakken").
next(secret_handshake_maken, s18, "true", s19).

move(secret_handshake_maken, s19, say).
text(secret_handshake_maken, s19, "En ze bewegen, om een begroeting te maken, passend bij het liedje").
next(secret_handshake_maken, s19, "true", s20).

move(secret_handshake_maken, s20, say).
text(secret_handshake_maken, s20, "Dan sla ik die beweging op, zodat ik hem daarna weer kan nadoen").
next(secret_handshake_maken, s20, "true", s21).

move(secret_handshake_maken, s21, say).
moveConfig(secret_handshake_maken, s21, [eventListener=['true'='RightBumperPressed']]).
text(secret_handshake_maken, s21, "Als je er klaar voor bent, kun je op mijn teen onder het groene lampje drukken").
set_stiffness(secret_handshake_maken, s21, ['RArm', 'LArm'], 0).
leds(secret_handshake_maken, s21, direct, ['RightFootLeds'], ['groen']).
next(secret_handshake_maken, s21, "true", s22).

move(secret_handshake_maken, s22, say).
text(secret_handshake_maken, s22, "Pak mijn armen maar vast. Je kunt bewegen in 3. 2. 1.").
leds(secret_handshake_maken, s22, direct, ['RightFootLeds'], ['wit']).
next(secret_handshake_maken, s22, "true", s23).

move(secret_handshake_maken, s23, say).
record_motion(secret_handshake_maken, s23, ['RArm', 'LArm'], 0).
audio(secret_handshake_maken, s23, id, handshake_sound).
next(secret_handshake_maken, s23, "true", s24).

move(secret_handshake_maken, s24, say).
moveConfig(secret_handshake_maken, s24, [noAnimation="true"]).
text(secret_handshake_maken, s24, "3, 2, 1, klaar.").
next(secret_handshake_maken, s24, "true", s25).

move(secret_handshake_maken, s25, say).
moveConfig(secret_handshake_maken, s25, [umVariable=handshake_motion]).
save_motion(secret_handshake_maken, s25, recording, ['RArm', 'LArm']).
next(secret_handshake_maken, s25, "true", s26).

move(secret_handshake_maken, s26, say).
text(secret_handshake_maken, s26, "Het is heel mooi geworden.").
next(secret_handshake_maken, s26, "true", s27).

move(secret_handshake_maken, s27, say).
text(secret_handshake_maken, s27, "We gaan het zo terug kijken").
next(secret_handshake_maken, s27, "true", s28).

move(secret_handshake_maken, s28, say).
text(secret_handshake_maken, s28, "Maar eerst wil ik nog wat zeggen.").


 