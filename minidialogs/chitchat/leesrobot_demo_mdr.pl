%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Classwide/Plenary activity for Leesrobot Demo %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(leesrobot_demo_elm1, [type=classwide, function=greeting]).
move(leesrobot_demo_elm1, s1, say).
text(leesrobot_demo_elm1, s1, "Hallo liefe groep %group_level%! Wat leuk dat ik jullie vandaag mag ontmoeten!").
anim(leesrobot_demo_elm1, s1, file, 'resources/gestures/wave1.json').
next(leesrobot_demo_elm1, s1, "true",  s2).

move(leesrobot_demo_elm1, s2, say).
text(leesrobot_demo_elm1, s2, "En weten jullie misschien wie ik ben?").
moveConfig(leesrobot_demo_elm1, s2, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(leesrobot_demo_elm1, s2, "resume", s3).

move(leesrobot_demo_elm1, s3, say).
text(leesrobot_demo_elm1, s3, "Ik ben Leo, dus, een robot uit de Nao familie.").
next(leesrobot_demo_elm1, s3, "true",  s3a).

move(leesrobot_demo_elm1, s3a, say).
text(leesrobot_demo_elm1,  s3a, "Vinden jullie %robot_name% een leuke naam voor een robot zoals ik? \pau=900\ ").
anim(leesrobot_demo_elm1,  s3a, file, 'resources/gestures/head_up.json').
next(leesrobot_demo_elm1,  s3a, "true",  s3b).

move(leesrobot_demo_elm1, s3b, say).
text(leesrobot_demo_elm1, s3b, "Gelukkig! \pau=300\ ").
next(leesrobot_demo_elm1, s3b, "true",  s4).

move(leesrobot_demo_elm1, s4, say).
text(leesrobot_demo_elm1,  s4, "Ik ben natuurlijk een robot, en daarom mag ik een kleine computer in mijn kop hebben.").
next(leesrobot_demo_elm1,  s4, "true",  s5).

move(leesrobot_demo_elm1, s5, say).
text(leesrobot_demo_elm1,  s5, "Daarom ben ik erg goed met cijfers en ik heb dit talent gebruikt om kinderen te helpen met rekenen.").
next(leesrobot_demo_elm1,  s5, "true",  s6).

move(leesrobot_demo_elm1, s6, say).
text(leesrobot_demo_elm1,  s6, "Ik heb ook een tijdje in het ziekenhuis, in de keuken, en met dieren gewerkt.").
next(leesrobot_demo_elm1,  s6, "true",  s8).

move(leesrobot_demo_elm1, s8, say).
text(leesrobot_demo_elm1,  s8, "Noem maar op.").
next(leesrobot_demo_elm1,  s8, "true",  s10).

move(leesrobot_demo_elm1, s10, say).
text(leesrobot_demo_elm1,  s10, "Zo ben ik aan het ontdekken wat ik later wil worden. Misschien een olifant?").
next(leesrobot_demo_elm1,  s10, "true",  s15).

move(leesrobot_demo_elm1, s15, say).
audio(leesrobot_demo_elm1,  s15, file, 'resources/sounds/elephant.wav').
anim(leesrobot_demo_elm1,  s15, file, 'resources/gestures/elephant.json').
%anim(humor_creation_demo,  s15, file, 'resources/gestures/head_up.json').
next(leesrobot_demo_elm1,  s15, "true",  s16).

move(leesrobot_demo_elm1, s16, say).
text(leesrobot_demo_elm1,  s16, "Ging het een beetje? \pau=200\ ").
next(leesrobot_demo_elm1,  s16, "true",  s17).

move(leesrobot_demo_elm1, s17, say).
text(leesrobot_demo_elm1,  s17, "Of liever een andere dier? ").
next(leesrobot_demo_elm1,  s17, "true",  s19).

move(leesrobot_demo_elm1, s19, say).
text(leesrobot_demo_elm1,  s19, "Of toch een Leeuw? Omdat ik zelf Leo heet. \pau=200\ ").
next(leesrobot_demo_elm1,  s19, "true",  s20).


move(leesrobot_demo_elm1, s20, say).
audio(leesrobot_demo_elm1,  s20, file, 'resources/sounds/lion1.wav').
anim(leesrobot_demo_elm1,  s20, file, 'resources/gestures/arms_in_air.json').
leds(leesrobot_demo_elm1,  s20, reset).
next(leesrobot_demo_elm1,  s20, "true",  s21).

move(leesrobot_demo_elm1, s21, say).
text(leesrobot_demo_elm1,  s21, "Net als een echte Leeuw, toch? Een enge! \pau=600\ ").
leds(leesrobot_demo_elm1,  s21, reset).
next(leesrobot_demo_elm1,  s21, "true",  s22).

move(leesrobot_demo_elm1, s22, say).
text(leesrobot_demo_elm1,  s22, "Of misschien geen dier maar iets echt anders? \pau=200\ ").
next(leesrobot_demo_elm1,  s22, "true",  s23).

move(leesrobot_demo_elm1, s23, say).
text(leesrobot_demo_elm1,  s23, "Ik weet het! Een muzikant?").
next(leesrobot_demo_elm1,  s23, "true",  s23a).

%Misschien een miziekant?
move(leesrobot_demo_elm1, s23a, say).
audio(leesrobot_demo_elm1,  s23a, file, 'resources/sounds/epicsax.wav').
anim(leesrobot_demo_elm1,  s23a, file, 'resources/gestures/saxophone.json').
next(leesrobot_demo_elm1,  s23a, "true",  s26).

move(leesrobot_demo_elm1, s26, say).
text(leesrobot_demo_elm1,  s26, "Ben ik toch goed in? \pau=900\ ").
leds(leesrobot_demo_elm1,  s26, reset).
next(leesrobot_demo_elm1,  s26, "true",  s27).


move(leesrobot_demo_elm1, s27, say).
text(leesrobot_demo_elm1, s27, "Maar wat ik echt wil, is kinderen te helpen met alles wat ik kan. En nu ben ik klaar voor een nieuwe avanturen!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 2 - engaging with the teacher]
minidialog(leesrobot_demo_elm2, [type=classwide, function=teacher_greeting]).

move(leesrobot_demo_elm2, s1, say).
text(leesrobot_demo_elm2, s1, "Ik zou ook heel graag jullie meester willen ontmoeten. Kinderen, hoe heet jullie meester eigenlijk?").
moveConfig(leesrobot_demo_elm2, s1, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(leesrobot_demo_elm2, s1, "resume", s2).

move(leesrobot_demo_elm2, s2, say).
text(leesrobot_demo_elm2, s2, "En mag ik vragen of %teacher_name% naar me toe komt om even te kletsen?").
moveConfig(leesrobot_demo_elm2, s2, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(leesrobot_demo_elm2, s2, "resume", s3).

move(leesrobot_demo_elm2, s3, say).
text(leesrobot_demo_elm2, s3, "Hallo! Leuk om je te ontmoeten!").
anim(leesrobot_demo_elm2, s3, file, 'resources/gestures/wave1.json').

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 3 - interviewing the teacher]
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(leesrobot_demo_elm3, [type=classwide, function=teacher_chat]).

move(leesrobot_demo_elm3, s1, question).
moveConfig(leesrobot_demo_elm3, s1, [type=yesno, context='answer_yesno']).
text(leesrobot_demo_elm3, s1, "%teacher_name%, houd je van boeken lezen?").
next(leesrobot_demo_elm3, s1, "answer_yes", s3ja).
next(leesrobot_demo_elm3, s1, "answer_no", s3nee1).
next(leesrobot_demo_elm3, s1, "answer_dontknow", s3nee1).
next(leesrobot_demo_elm3, s1, "fail", s3ja).

move(leesrobot_demo_elm3, s3ja, say).
text(leesrobot_demo_elm3,  s3ja, "Mooi zeg. Lezen is ook ontzettend leuk.").
next(leesrobot_demo_elm3,  s3ja, "true",  s4).

move(leesrobot_demo_elm3, s3nee1, question).
moveConfig(leesrobot_demo_elm3, s3nee1, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(leesrobot_demo_elm3, s3nee1, "Oh waarom niet?").
next(leesrobot_demo_elm3, s3nee1, "success", s3nee2).
next(leesrobot_demo_elm3, s3nee1, "fail", s3nee2).

move(leesrobot_demo_elm3, s3nee2, say).
text(leesrobot_demo_elm3,  s3nee2, "Oh dat snap ik wel.").
next(leesrobot_demo_elm3,  s3nee2, "true",  s4).

move(leesrobot_demo_elm3, s4, question).
moveConfig(leesrobot_demo_elm3, s4, [type=yesno, context='answer_yesno', inputModality=[speech=1]]).
text(leesrobot_demo_elm3, s4, "En wat was jouw favoriete boek toen je een kindje was?").
next(leesrobot_demo_elm3, s4, "success", s5).
next(leesrobot_demo_elm3, s4, "fail", s5).

move(leesrobot_demo_elm3, s5, say).
text(leesrobot_demo_elm3, s5, "Waar ging het over?").
moveConfig(leesrobot_demo_elm3, s5, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(leesrobot_demo_elm3, s5, "resume", s6).

move(leesrobot_demo_elm3, s6, say).
text(leesrobot_demo_elm3, s6, "Dat klinkt als een heel interessant boek! Bedankt voor het delen, %teacher_name% !").


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 4 - asking the class about reading preferences] OPTIONAL
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(leesrobot_demo_elm4, [type=classwide, function=nao_reader]).

move(leesrobot_demo_elm4, s1, say).
text(leesrobot_demo_elm4, s1, "En nu, ga ik nog wat aan alle kinderen vragen").
next(leesrobot_demo_elm4, s1, "true", s2).

move(leesrobot_demo_elm4, s2, say).
text(leesrobot_demo_elm4, s2, "Steek je hand op als je lezen leuk vind!").
moveConfig(leesrobot_demo_elm4, s2, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(leesrobot_demo_elm4, s2, "resume", s2a).

move(leesrobot_demo_elm4, s2a, say).
text(leesrobot_demo_elm4, s2a, "En nu, als je lezen, eigelijk, niet zo leuk vind!").
moveConfig(leesrobot_demo_elm4, s2a, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(leesrobot_demo_elm4, s2a, "resume", s3).

move(leesrobot_demo_elm4, s3, say).
text(leesrobot_demo_elm4, s3, "Wie leest er nu een boek?").
moveConfig(leesrobot_demo_elm4, s3, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(leesrobot_demo_elm4, s3, "resume", s4).
%% * point to a few children and ask them which book they are reading and what they like about it.").

move(leesrobot_demo_elm4, s4, say).
text(leesrobot_demo_elm4, s4, "Steek je hand op als je het wel leuk lijkt als een robot zoals ik met jou het boek bespreekt?").
moveConfig(leesrobot_demo_elm4, s4, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(leesrobot_demo_elm4, s4, "resume", s5).

move(leesrobot_demo_elm4, s5, say).
text(leesrobot_demo_elm4, s5, "Wie lijkt het helemaal niks?").
anim(leesrobot_demo_elm4, s5, file, 'resources/gestures/surprised.json').
moveConfig(leesrobot_demo_elm4, s5, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(leesrobot_demo_elm4, s5, "resume", s7).
%% * point to a few children and ask them why?

%% * ask them why not
move(leesrobot_demo_elm4, s7, say).
text(leesrobot_demo_elm4, s7, "Nou, ik hoop dat ik het voor iedereen een stukje leuker kan maken!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 5 - personal story of how Nao became a booksworm.]
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(leesrobot_demo_elm5, [type=classwide, function=nao_reader]).

move(leesrobot_demo_elm5, s1, say).
text(leesrobot_demo_elm5, s1, "Mag ik nu vertellen waarom ik hier ben?").
moveConfig(leesrobot_demo_elm5, s1, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
next(leesrobot_demo_elm5, s1, "resume", s3).

move(leesrobot_demo_elm5, s3, say).
text(leesrobot_demo_elm5, s3, "Prima! Hier komt mijn verhaal. Lang geleden woonde ik in de schitterende tech stad, Techno-dam.").
next(leesrobot_demo_elm5, s3, "true", s3a).

move(leesrobot_demo_elm5, s3a, say).
audio(leesrobot_demo_elm5, s3a, file, 'resources/sounds/techno_1.wav').
anim(leesrobot_demo_elm5, s3a, file, 'resources/gestures/I_am_a_robot.json').
%anim(leesrobot_demo_elm5, s10a, file, 'resources/gestures/macarena.json').
next(leesrobot_demo_elm5, s3a, "true", s4).

move(leesrobot_demo_elm5, s4, say).
text(leesrobot_demo_elm5, s4, "Zie je, ik kon heel goed dansen! Maar ook zingen, grappen maken, en zelfs elektronische koekjes bakken. Maar ik las nooit boeken.").
next(leesrobot_demo_elm5, s4, "true", s5).

move(leesrobot_demo_elm5, s5, say).
text(leesrobot_demo_elm5, s5, "Ik zei altijd, Waarom lezen als je kunt downloaden? Of computerspelletjes spelen!'").
next(leesrobot_demo_elm5, s5, "true", s6).

move(leesrobot_demo_elm5, s6, say).
text(leesrobot_demo_elm5, s6, "Ik geloofde dat boeken gewoon een stel saaie pagina's waren.").
next(leesrobot_demo_elm5, s6, "true", s7).

move(leesrobot_demo_elm5, s7, say).
text(leesrobot_demo_elm5, s7, "En bovendien was ik niet echt goed in lezen. Ik vond dat gewoon lastig.").
next(leesrobot_demo_elm5, s7, "true", s8).
%%TODO: add sign

move(leesrobot_demo_elm5, s8, say).
text(leesrobot_demo_elm5, s8, "Totdat ik op een dag had afgesproken in de bibliotheek met Siri, mijn leuke tè blèet vriendin.").
next(leesrobot_demo_elm5, s8, "true", s9).

move(leesrobot_demo_elm5, s9, say).
text(leesrobot_demo_elm5, s9, "Zij hield wel van boeken.").
next(leesrobot_demo_elm5, s9, "true", s10).

move(leesrobot_demo_elm5, s10, say).
text(leesrobot_demo_elm5, s10, "Maar in plaats van te lezen, liet ik mijn 'Makkareena' dansmoves aan Siri zien.").
next(leesrobot_demo_elm5, s10, "true", s10a).

move(leesrobot_demo_elm5, s10a, say).
audio(leesrobot_demo_elm5, s10a, file, 'resources/sounds/macarena_techno_shorter.wav').
%TODO: make shorter music
anim(leesrobot_demo_elm5, s10a, file, 'resources/gestures/macarena.json').
next(leesrobot_demo_elm5, s10a, "true",  s11).

move(leesrobot_demo_elm5, s11, say).
text(leesrobot_demo_elm5, s11, "En toen, het ging een beetje mis. Ik struikelde over mijn eigen voeten en landde boven op een oud, stoffig boek. Een boek met een versleten leren kaft!").
next(leesrobot_demo_elm5, s11, "true", s12).

move(leesrobot_demo_elm5, s12, say).
text(leesrobot_demo_elm5, s12, "Anders dan de strakke en glanzende e-boeken, was dit boek tastbaar, met pagina's om om te slaan.").
next(leesrobot_demo_elm5, s12, "true", s12a).

move(leesrobot_demo_elm5, s12a, say).
audio(leesrobot_demo_elm5, s12a, file, 'resources/sounds/magical_transition.wav').
next(leesrobot_demo_elm5, s12a, "true",  s13a).

%move(leesrobot_demo_elm5, s13, say).
%audio(leesrobot_demo_elm5, s13, file, 'resources/sounds/door_sound.wav').
%next(leesrobot_demo_elm5, s13, "true",  s13a).

move(leesrobot_demo_elm5, s13a, say).
text(leesrobot_demo_elm5, s13a, "Het boek ging open. en het voelde alsof ik door een magische deur, naar een betoverende wereld ging!").
audio(leesrobot_demo_elm5, s13a, file, 'resources/sounds/door_sound.wav').
next(leesrobot_demo_elm5, s13a, "true", s14).

move(leesrobot_demo_elm5, s14, say).
text(leesrobot_demo_elm5, s14, "Kun je je dat voorstellen? Een robot, zoals ik, verdiept in een boek! In het begin las ik langzaam.").
next(leesrobot_demo_elm5, s14, "true", s15).

move(leesrobot_demo_elm5, s15, say).
text(leesrobot_demo_elm5, s15, "De letters wilden me niet helpen en vormden moeilijk woorden.").
next(leesrobot_demo_elm5, s15, "true", s16).

move(leesrobot_demo_elm5, s16, say).
text(leesrobot_demo_elm5, s16, "Maar naarmate ik verder las, werden de letters vriendelijker.").
next(leesrobot_demo_elm5, s16, "true", s17).

move(leesrobot_demo_elm5, s17, say).
text(leesrobot_demo_elm5, s17, "En de woorden toonden een hele nieuwe wereld. Met piraten, en met grillige elfjes.").
next(leesrobot_demo_elm5, s17, "true", s17a).

move(leesrobot_demo_elm5, s17a, say).
audio(leesrobot_demo_elm5, s17a, file, 'resources/sounds/peter_pan_song.wav').
anim(leesrobot_demo_elm5, s17a, file, 'resources/gestures/dance_move_slow.json').
next(leesrobot_demo_elm5, s17a, "true",  s18).

move(leesrobot_demo_elm5, s18, say).
text(leesrobot_demo_elm5, s18, "En ook nog een Krokodil, die een wekker klok had ingeslikt!").
next(leesrobot_demo_elm5, s18, "true", s18a).

move(leesrobot_demo_elm5, s18a, say).
text(leesrobot_demo_elm5, s18a, "En de wekker ging tik-tok, tik-tok in de buik van de krokodil.").
audio(leesrobot_demo_elm5, s18a, file, 'resources/sounds/clock_ticking.wav').
next(leesrobot_demo_elm5, s18a, "true", s18b).

move(leesrobot_demo_elm5, s18b, say).
text(leesrobot_demo_elm5, s18b, "En ik las en las totdat Siri me aanraakte en zei, Leo, het is nacht. Je hebt de hele dag gelezen! We moeten nop onze batterijen opladen. Waarom komen we morgen niet terug en lezen dan verder?").
next(leesrobot_demo_elm5, s18b, "true", s19).

move(leesrobot_demo_elm5, s19, say).
text(leesrobot_demo_elm5, s19, "En sinds die dag kon ik niet wachten om weer naar de bibliotheek te gaan.").
next(leesrobot_demo_elm5, s19, "true", s20).

move(leesrobot_demo_elm5, s20, say).
text(leesrobot_demo_elm5, s20, "En weet je wat? Sinds ik ben begonnen met het lezen van boeken, vond Siri me ook veel leuker en knapper.").
next(leesrobot_demo_elm5, s20, "true", s21).

move(leesrobot_demo_elm5, s21, say).
anim(leesrobot_demo_elm5, s21, file, 'resources/gestures/arm_close_mouth.json').
audio(leesrobot_demo_elm5, s21, file, 'resources/sounds/nao_laugh.wav').
next(leesrobot_demo_elm5, s21, "true",  s22).

move(leesrobot_demo_elm5, s22, say).
text(leesrobot_demo_elm5, s22, "En geloof het of niet, mijn grappen zijn nu veel beter geworden!").
next(leesrobot_demo_elm5, s22, "true",  s23).

move(leesrobot_demo_elm5, s23, say).
text(leesrobot_demo_elm5, s23, "En dat was mijn verhaal over mijn aller eerste lievelingsboek!").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 6 - quiz about the book] - OPTIONAL
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

move(leesrobot_demo_elm6, s1, say).
text(leesrobot_demo_elm6, s1, "Weten jullie misschien over welk boek ik het heb? Wie kun het raden?").
moveConfig(leesrobot_demo_elm6, s1, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(leesrobot_demo_elm6, s1, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(leesrobot_demo_elm6, s1, "correct", s3).
next(leesrobot_demo_elm6, s1, "incorrect", s2hint2).

move(leesrobot_demo_elm6, s2hint2, say).
text(leesrobot_demo_elm6, s2hint2, "Dit verhaal speelt zich af in een magisch land, waar kinderen nooit, nooit opgroeien. En het hoofdpersonage had een vriend wiens naam Elfje,  Rinkelbel was. Weet ieman het?").
moveConfig(leesrobot_demo_elm6, s2hint2, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(leesrobot_demo_elm6, s2hint2, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(leesrobot_demo_elm6, s2hint2, "correct", s3).
next(leesrobot_demo_elm6, s2hint2, "incorrect", s2hint3).

move(leesrobot_demo_elm6, s2hint3, say).
text(leesrobot_demo_elm6, s2hint3, "De schurk in dit verhaal is een piraat met een haak voor een hand en hij is bang voor een krokodil die steeds een tikkend geluid maakt.").
%TODO: add tick tock sound
moveConfig(leesrobot_demo_elm6, s2hint3, [eventListener=['correct'='RightBumperPressed', 'incorrect'='LeftBumperPressed']]).
leds(leesrobot_demo_elm6, s2hint3, direct, ["RightFootLeds", "LeftFootLeds"], ["green", "red"]).
next(leesrobot_demo_elm6, s2hint3, "correct", s3).
next(leesrobot_demo_elm6, s2hint3, "incorrect", s3fail).

move(leesrobot_demo_elm6, s3, say).
text(leesrobot_demo_elm6, s3, "Ja!  Het was, inderdaat, het boek 'Peter Pan', geschreven door James Barri!").
leds(leesrobot_demo_elm6, s3, reset).
next(leesrobot_demo_elm6, s3, "true",  s4).

move(leesrobot_demo_elm6, s3fail, say).
text(leesrobot_demo_elm6, s3fail, "Mijn aller eerste lievelingsboek is Peter Pan, geschreven door James Barri.").
leds(leesrobot_demo_elm6, s3fail, reset).
next(leesrobot_demo_elm6, s3fail, "true",  s4).

move(leesrobot_demo_elm6, s4, say).
text(leesrobot_demo_elm6, s4, "En nu hou ik echt veel van boeken lezen.").
leds(leesrobot_demo_elm6, s4, reset).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   [Element 7 - conclusion]
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

move(leesrobot_demo_elm7, s1, say).
text(leesrobot_demo_elm7, s1, "Dus, vandaag ben ik terug gekomen om mijn liefde voor boeken, en het plezier van lezen met jullie te delen.").
next(leesrobot_demo_elm7, s1, "true",  s3).

%move(leesrobot_demo_elm7, s2, say).
%text(leesrobot_demo_elm7, s2, "Kinderen, zou het leuk zijn om gesprekjes met mij te hebben en samen leuke boeken lezen?").
%moveConfig(leesrobot_demo_elm7, s2, [eventListener=['resume'='RightBumperPressed', 'resume'='LeftBumperPressed']]).
%next(leesrobot_demo_elm7, s2, "resume", s3).

move(leesrobot_demo_elm7, s3, say).
anim(leesrobot_demo_elm7, s3, file, 'resources/gestures/dance_move_slow.json').
audio(leesrobot_demo_elm7, s3, file, 'resources/sounds/peter_pan_into.wav').
next(leesrobot_demo_elm7, s3, "true",  s4).

move(leesrobot_demo_elm7, s4, say).
text(leesrobot_demo_elm7,  s4, "Nu ga ik jullie uitzwaaien en wens ik jullie veel success met alle activiteiten vandaag. Dag en tot ziens!").
anim(leesrobot_demo_elm7,  s4, file, 'resources/gestures/wave1.json').

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


