%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Leesrobot/Bookworm project - Session 1 %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(workinprogress, [type=chitchat, theme=personalia, topic=general]).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%% Greeting %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(workinprogress, s1, say).
text(workinprogress, s1, "Hoi! Wat leuk dat je er bent!").
next(workinprogress, s1, "true", s2).

move(workinprogress, s2, say).
moveConfig(workinprogress, s2, [type=input, context="binnenspel", options=['tekenen', 'lezen', 'gamen'], fast=yes, topics=[success=['_answer']], umVariable=binnenspel]).
text(workinprogress, s2, "Als het een regenachtige dag is, wat doe je dan het allerliefste binnen?").
next(workinprogress, s2, "success", s3).

move(workinprogress, s3, say).
moveConfig(workinprogress, s2, [type=input, context="buitenspel", options=['voetballen', 'verstoppertje', ''], fast=yes, topics=[success=['_answer']], umVariable=buitenspel]).
text(workinprogress, s3, "Wat doe je graag als de zon schijnt en je lekker kan buitenspelen?").
next(workinprogress, s3, "success", s4).

move(workinprogress, s4, say).
moveConfig(workinprogress, s4, [type=input, context="game", options=['minecraft', 'fortnite', 'clash of clans'], fast=yes, topics=[success=['_answer']], umVariable=game]).
text(workinprogress, s4, "wat is jouw favoriete computerspel of game?").
next(workinprogress, s4, "success", s5).

move(workinprogress, s5, say).
moveConfig(workinprogress, s5, [type=input, context="food", options=['pasta', 'patat', 'sushi'], fast=yes, topics=[success=['_answer']], umVariable=food]).
text(workinprogress, s5, "wat is jouw lievelingseten?").
next(workinprogress, s5, "success", s6).

move(workinprogress, s6, say).
moveConfig(workinprogress, s6, [type=input, context="sport", options=['voetbal', 'handbal', ''], fast=yes, topics=[success=['_answer']], umVariable=sport]).
text(workinprogress, s6, "wat is jouw favoriete sport?").
next(workinprogress, s6, "success", s7).

move(workinprogress, s7, say).
moveConfig(workinprogress, s7, [type=input, context="answer_yesno", options=['ja', 'nee'], fast=yes, topics=[success=['_answer']], umVariable=huisdieryn]).
text(workinprogress, s7, "Heb jij een huistdier").
next(workinprogress, s7, "success", s8).

move(workinprogress, s8, say).
moveConfig(workinprogress, s8, [type=input, context="huisdier", options=['hond', 'kat', 'hamster', 'rat'], fast=yes, topics=[success=['_answer']], umVariable=huisdier]).
text(workinprogress, s8, "Wat voor soort dier is je huisdier?").
next(workinprogress, s8, "answer_yes", s9).


%unsure if this will work, might be worthwile to try out. or leave it as open question
move(workinprogress, s9, say).
moveConfig(workinprogress, s9, [type=input, context="specialinterest", options=['yes', 'no'], fast=yes, topics=[success=['_answer']], umVariable=specialinterest]).
text(workinprogress, s9, "Heb jij een bijzondere interesse?").
next(workinprogress, s9, "answer_yes", s10).

move(workinprogress, s9, say).
moveConfig(workinprogress, s9, [type=input, context="hobby", options=['voetballen', 'stenen zoeken'], fast=yes, topics=[success=['_answer']], umVariable=hobby]).
text(workinprogress, s9, "Wat is jouw hobby??").
next(workinprogress, s9, "answer_yes", s10).

move(workinprogress, s11, question).
moveConfig(workinprogress, s11, [type=input, context="animal", options=['kat', 'hond','olifant', 'varken', 'koe'], topics=[success=['_answer']], umVariable=animal]).
text(workinprogress, s11, "Wat is jouw favoriete dier?").
next(workinprogress, s11, "success", s12).


move(workinprogress, s12, question).
moveConfig(workinprogress, s12, [type=input, context="Booklength", options=["lange", "korte", "maakt niet uit"], topics=[success=['_answer']], umVariable=booklength]).
text(workinprogress, s12, "Hou je meer van lange of van korte verhalen?").
next(workinprogress, s12, "success",13).

minidialog(first_intro, [type=chitchat, theme=personalia, topic=backstory]).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%% Greeting %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(first_intro, s1, say).
text(first_intro, s1, "Hoi! Wat leuk dat je er bent!").
next(first_intro, s1, "true", s2).

move(first_intro, s2, say).
moveConfig(first_intro, s2, [waitTimer=6000]).
text(first_intro, s2, "Hoe heet jij?").
next(first_intro, s2, "true", s3).

move(first_intro, s3, say).
text(first_intro, s3, "Aangenaam %first_name%! Leuk je te ontmoeten").
next(first_intro, s3, "true", s4).

move(first_intro, s4, say).
text(first_intro, s4, "Volgens mij hebben wij elkaar al eerder een keer gezien in de klas.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(backstory_bookworm, [type=chitchat, theme=personalia, topic=backstory]).
move(backstory_bookworm, s1, say).
text(backstory_bookworm, s1, "Tegenwoordig ben ik dus een leesrobot. Ik help kinderen om lezen wat leuker te vinden").
next(backstory_bookworm, s1, "true", s5a).

move(backstory_bookworm, s5a, say).
text(backstory_bookworm, s5a, "Dat is niet altijd zo geweest").
next(backstory_bookworm, s5a, "true", s6b).

move(backstory_bookworm, s6b, say).
text(backstory_bookworm, s6b, "Vroeger vond ik lezen zelf namelijk helemaal niet zo leuk zoals je misschien al weet.").
next(backstory_bookworm, s6b, "true", s8).

move(backstory_bookworm, s8, say).
text(backstory_bookworm, s8, "Totdat ik zelf een lievelingsboek kreeg: Peter Pan van James Barri is dat. Kan je je nog herinneren dat ik daar over vertelde?").
next(backstory_bookworm, s8, "true", s9).

move(backstory_bookworm, s9, say).
text(backstory_bookworm, s9, "Dat boek heeft me echt geleerd hoe leuk het is om je fantasie te gebruiken").
next(backstory_bookworm, s9, "true", s10).

move(backstory_bookworm, s10, say).
moveConfig(backstory_bookworm, s10, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(backstory_bookworm, s10, "Hee %first_name% Wat is eigenlijk jouw lievelingsboek?").
next(backstory_bookworm, s10, "true", s11).

move(backstory_bookworm, s11, say).
moveConfig(backstory_bookworm, s11, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(backstory_bookworm, s11, "Wat vind je daar zo leuk aan?").
next(backstory_bookworm, s11, "succes", s12).

move(backstory_bookworm, s12, say).
text(backstory_bookworm, s12, "Oh dat klinkt ook leuk zeg! Ik kan me niet goed herinneren of ik die ooit gelezen heb eigenlijk!").
next(backstory_bookworm, s12, "true", s13).

move(backstory_bookworm, s13, say).
text(backstory_bookworm, s13, "Ik heb wel best wat boeken gelezen. Maar het onthouden van alles lukt niet altijd. Dat vind ik ook niet zo erg.").
next(backstory_bookworm, s13, "true", s14).

move(backstory_bookworm, s14, say).
text(backstory_bookworm, s14, "Weet je nog dat ik vertelde over Siri? Die mij hielp bij het lezen van mijn eerste favoriete boek?").
next(backstory_bookworm, s14, "true", s16).

move(backstory_bookworm, s16, say).
text(backstory_bookworm, s16, "Sindsdien vond ik het boeken lezen zo leuk, dat ik zelfs boeken ben gaan sparen.").
next(backstory_bookworm, s16, "true", s17).

move(backstory_bookworm, s17, say).
text(backstory_bookworm, s17, "Weet je wat ik zo leuk vind aan echte boeken van papier? Ze zijn vaak zo mooi gemaakt! met een plaat op de voorkant en ze ruiken soms zo lekker.").
next(backstory_bookworm, s17, "true", s18).

move(backstory_bookworm, s18, say).
text(backstory_bookworm, s18, "Door dat sparen raakte mijn boekenkast zo vol dat de kast uitpuilde van de boeken en ze niet meer in mijn boekenkast passen").
next(backstory_bookworm, s18, "true", s19).

move(backstory_bookworm, s19, say).
text(backstory_bookworm, s19, "Het zijn het er wel iets van 160!").
next(backstory_bookworm, s19, "true", s20).

move(backstory_bookworm, s20, say).
moveConfig(backstory_bookworm, s20, [type=input, context="bookamount", options=['minder dan 5', 'meer dan 5'], fast=yes, topics=[success=['_answer']], umVariable=amount_books]).
text(backstory_bookworm, s20, "Hoeveel boeken heb jij ongeveer in je kamer denk je? minder dan 5 of meer dan 5?").
next(backstory_bookworm, s20, "success", s20a).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(backstory_bookworm, s20a, say).
text(backstory_bookworm, s20a, "Zo dat zijn er behoorlijk veel").
next(backstory_bookworm, s20a, "true", s21).

move(backstory_bookworm, s20a, say).
text(backstory_bookworm, s20a, "Oh dat is al het begin van een goeie verzameling").
next(backstory_bookworm, s20a, "true", s21).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(backstory_bookworm, s21, say).
text(backstory_bookworm, s21, "Doordat ik nu zo veel boeken heb, leen ik ze uit aan nieuwe vrienden.").
next(backstory_bookworm, s21, "true", s21a).

move(backstory_bookworm, s21a, say).
text(backstory_bookworm, s21a, "Die hebben dan weer wat nieuws om te lezen!").
next(backstory_bookworm, s21a, "true", s22).

move(backstory_bookworm, s22, say).
text(backstory_bookworm, s22, "Dan ga ik schatzoeken in mijn boekenkast. Ik kan voor iedereen wel wat vinden").
next(backstory_bookworm, s22, "true", s23).

move(backstory_bookworm, s23, say).
text(backstory_bookworm, s23, "Soms vind ik een boek waarvan ik denk dat het helemaal bij iemand past, maar soms kies ik er ook een omdat ik denk dat het leuk is voor diegene om eens wat anders te lezen.").
next(backstory_bookworm, s23, "true", s24).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(fantasie, [type=chitchat, theme=personalia, topic=personalia]).
move(fantasie, s1, say).
text(fantasie, s1, "Door de boeken die ik lees leer ik steeds beter lezen. Dat kan ik namelijk niet zo goed als echte kinderen zoals jij.").
next(fantasie, s1, "true", s2).

move(fantasie, s2, say).
text(fantasie, s2, "Wel kan ik ook goed fantaseren. Dus als ik iets geks zeg komt dat misschien daardoor.").
next(fantasie, s2, "true", s3).

move(fantasie, s3, say).
text(fantasie, s3, "Vandaag gaan we nog niet lezen, maar verhalen bedenken. Dan kan ik leren over waar jij van houd, en jij kan leren wat ik leuk vind.").
next(fantasie, s3, "true", s4).

move(fantasie, s3, say).
moveConfig(fantasie, s3, [type=input, context="answer_yesno", options=['ja', 'nee'], fast=yes, topics=[success=['_answer']], umVariable=imaginestories]).
text(fantasie, s3, "Verzin jij weleens zelf verhalen?").
next(fantasie, s3, "answer_yes", s4a).
next(fantasie, s3, "answer_no", s4b).
next(fantasie, s3, "answer_dontknow", s5).
next(fantasie, s3, "fail", s5).

move(fantasie, s4a, say).
text(fantasie, s4a, "Ik verzin ook graag zelf verhalen. Dan kan ik precies bedenken wat ik zelf in een boek zou willen.").
next(fantasie, s4a, "true", s5).

move(fantasie, s4b, say).
text(fantasie, s4b, "Oh! Ik denk dat je dat goed zou kunnen!").
next(fantasie, s4b, "true", s5).

move(fantasie, s5, say).
text(fantasie, s5, "Laten we het samen proberen!").
next(fantasie, s5, "true", s5a).
%%%%%% Thema extraction: please look carefully how to add themes. These should be based on the collection which we will find out.
move(fantasie, s5a, say).
text(fantasie, s5a, "Waar zal het verhaal over gaan? Ridders en prinsessen, ruimteschepen en planeten, pratende dieren, kinderen en kattenkwaad, kinderen die iets bijzonders kunnen, spannende speurneuzen of over griezelige fantasieen").
next(fantasie, s5a, "true", s6).

move(fantasie, s6, say).
moveConfig(fantasie, s6, [type=input, context="subject", options=['ridder en prinses', 'ruimteschip en planeten', 'pratend dier','kind en kattenkwaad', 'spannende speurneus', 'griezelige fantasie'], topics=[success=['_answer']], umVariable=subject]).
text(fantasie, s6, "Jij mag kiezen!").
next(fantasie, s6, "true", s7).

move(fantasie, s7, say).
text(fantasie, s7, "Dat is een goed onderwerp voor een verhaal!").
next(fantasie, s7, "true", s8).

move(fantasie, s8, say).
moveConfig(fantasie, s8, [type=input, context="place", options=['een ruimteschip', 'een sprookjesland hier ver vandaan', 'de grote stad','een dorp', 'een donker bos'], topics=[success=['_answer']], umVariable=place]).
text(fantasie, s8, "Waar speelt het verhaal zich af? Je kan kiezen uit: de ruimte, een sprookjesland, een stad in nederland of in een donker bos.").
next(fantasie, s8, "true", s9).

move(fantasie, s9, say).
text(fantasie, s9, "Oeh Spannend! Ik heb er al helemaal zin in! In dit verhaal mag alles wat je maar leuk lijkt om te bedenken.").
next(fantasie, s9, "true", s10).

move(fantasie, s10, say).
text(fantasie, s10, "Misschien is het goed om er even kort over na te denken voor we het verhaal zelf gaan bedenken").
next(fantasie, s10, "true", s11).

move(fantasie, s11, say).
text(fantasie, s11, "Het verhaal begint dan met er waren eens %subject% in %place%. Jij mag mij zelf vertellen hoe het verhaal verder zal gaan. Alles is goed. Denk er maar even 10 seconden over na.",[waitTimer=15000]).
next(fantasie, s11, "true", s12).
%%%%%%% where the generated story lives %%%%%%%%%
move(fantasie, s12, say).
moveConfig(fantasie, s12, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(fantasie, s12, "Kan jij het verhaal verder afmaken? Er was eens een %subject% in %place%: ").
next(fantasie, s12, "true", s13).

move(fantasie, s13, say).
text(fantasie, s13, "Wauw dit is echt het begin van een goed verhaal. Ik zou willen dat ik het als boek in mijn verzameling had. Maar dit specifieke verhaal heb ik niet.").
next(fantasie, s13, "true", s14).

move(fantasie, s14, say).
text(fantasie, s14, "Ik vind echt dat jij goed verhalen kan bedenken.").
next(fantasie, s14, "true", s15).

move(fantasie, s15, say).
text(fantasie, s15, "Later als ik ouder ben zou ik zelf ook wel boeken willen schrijven.").
next(fantasie, s15, "true", s16).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%5
minidialog(personal, [type=chitchat, theme=personalia, topic=personalia]).
move(personal, s1, say).
moveConfig(personal, s1, [type=input, context="profession", options=['voetballer', 'iets met kinderen', 'boer of boerin', 'gamer', 'influencer', 'ik weet het nog niet'], topics=[success=['_answer']], umVariable=profession]).
text(personal, s1, "Wat zou jij eigenlijk willen worden als je later groot bent?").
next(personal, s1, "success", s2).

move(personal, s2, question).
moveConfig(personal, s2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(personal, s2, "Wat lijkt jou daar leuk aan?").
next(personal, s2, "success", s3).

move(personal, s4, question).
moveConfig(personal, s4, [type=input, context="animal", options=['kat', 'hond','olifant', 'varken', 'koe'], topics=[success=['_answer']], umVariable=animal]).
text(personal, s4, "Wat is jouw favoriete dier?").
next(personal, s4, "success", s5).

move(backstory_bookworm, s5, say).
text(backstory_bookworm, s5, "Dat is inderdaad een mooi dier. Ik las laatst trouwens een boek waar %animal% in voor kwam.").
next(backstory_bookworm, s5, "true", s6).

move(backstory_bookworm, s6, say).
text(backstory_bookworm, s6, "Dat was echt een goed verhaal.").
next(backstory_bookworm, s6, "true", s6).

move(backstory_bookworm, s6, say).
text(backstory_bookworm, s6, "Ik ben even vergeten hoe het heet.").
next(backstory_bookworm, s6, "true", s7).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(literary, [type=chitchat, theme=books, topic=books]).
move(literary, s1, say).
text(literary, s1, "Ik ben trouwens dol op verhalen. Weet je, niet alleen boeken zitten vol met verhalen.").
next(literary, s1, "true", s2).

move(literary, s2, say).
text(literary, s2, "Games en films bijvoorbeeld ook.").
next(literary, s2, "true", s3).

move(literary, s3, question).
moveConfig(literary, s3, [type=input, context="StoryType", options=["een boek", "een game", "een film", "een stripboek"], topics=[success=['_answer']], umVariable=storytype]).
text(literary, s3, "Wat voor soort verhaal is jouw favoriete verhaal? Een boek, een game of een film").
next(literary, s3, "een boek",s4boek).
next(literary, s3, "een game", s4game).
next(literary, s3, "een film", s4film).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% BOEK %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

move(literary, s4boek, question).
moveConfig(literary, s4boek, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(literary, s4boek, "Wat vind je zo leuk aan %storytype%?").
next(literary, s4boek, "true", s5boek).

move(literary, s5boek, say).
text(backstory_bookworm, s5boek, "Er zijn natuurlijk ook heel veel soorten boeken. Bijvoorbeeld avonturenboeken, griezelboeken, informatieboeken en noem maar op.").
next(backstory_bookworm, s5boek, "true", s6boek).

move(literary, s6boek, question).
moveConfig(literaru, s6boek, [type=input, context="StoryType", options=["een avonturenboek", "een informatieboek", "een griezelboek", "een fantasieboek"], topics=[success=['_answer']], umVariable=genre]).
text(literary, s6boek, "Stel dat je zelf een boekenschrijver zou zijn, wat voor soort boek zou je dan schrijven?").
next(literary, s6boek, "true",s7).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% GAME %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(literary, s4game, question).
moveConfig(literary, s4game, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(literary, s4game, "Wat vind je zo leuk aan %storytype%?").
next(literary, s4game, "true", s5game).

move(literary, s5game, say).
text(literary, s5game, "Er zijn natuurlijk ook heel veel soorten verhalen in games, net als in boeken. Bijvoorbeeld avonturenboeken, griezelboeken, informatieboeken en noem maar op.").
next(literary, s5game, "true", s6game).

move(literary, s6game, question).
moveConfig(literary, s6game, [type=input, context="StoryType", options=["een avonturenboek", "een informatieboek", "een griezelboek", "een fantasieboek"], topics=[success=['_answer']], umVariable=storytype]).
text(literary, s5boek, "Als je zelf een boekenschrijver zou zijn en jij mocht een boek schrijven over jouw favoriete game, wat voor soort boek zou jij dan schrijven?").
next(literary, s6game, "true",s7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%% FILM %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(literary, s4game, question).
moveConfig(literary, s4game, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(literary, s4game, "Wat vind je zo leuk aan %storytype%?").
next(literary, s4game, "true", s5game).

move(literary, s5game, say).
text(literary, s5game, "Er zijn natuurlijk heel veel soorten films, net als boeken. Bijvoorbeeld avonturenboeken, griezelboeken, informatieboeken en noem maar op.").
next(literary, s5game, "true", s6game).

move(literary, s6game, question).
moveConfig(literaru, s6game, [type=input, context="StoryType", options=["een avonturenboek", "een informatieboek", "een griezelboek", "een fantasieboek"], topics=[success=['_answer']], umVariable=storytype]).
text(literary, s6game, "Als je zelf een boekenschrijver zou zijn, en jij mocht een boek schrijven over jouw favoriete film, wat voor soort boek zou je dan schrijven?").
next(literary, s6game, "true",s7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(literary, s7, say).
text(literary, s7, "Zo ik ben echt heel benieuwd hoe dat boek zou worden!").
next(literary, s7, "true", s8).

move(literary, s7, say).
text(literary, s7, "Mijn lievelingssoort verhalen zitten in boeken.").
next(literary, s7, "true", s8).

move(literary, s8, say).
text(literary, s8, "Altijd als ik niet weet wat voor soort nieuw boek ik wil doe ik een spelletje.").
next(literary, s8, "true", s9).

move(literary, s8, say).
text(literary, s8, "Dat spelletje heet: woordenkluts.").
next(literary, s8, "true", s9).

move(literary, s9, say).
text(literary, s9, "Dat werkt zo: Eerst denk ik dan altijd aan mijn favoriete verhaal").
next(literary, s9, "true", s10).

move(literary, s9, say).
text(literary, s9, "In mijn geval is dat Alice in Wonderland").
next(literary, s9, "true", s10).

move(literary, s9, say).
text(literary, s9, "Dan tel ik af van 3 naar 1 en dan roep ik zo veel mogelijk woorden die in mij op komen").
next(literary, s9, "true", s10).

move(literary, s9, say).
text(literary, s9, "Het leuke aan woordenkluts is dat alle woorden die ik bedenk goed zijn").
next(literary, s9, "true", s10).

move(literary, s9, say).
text(literary, s9, "Die woorden stop ik dan in het speciale computertje in mijn hoofd om een ander boek te vinden wat bij me kan passen").
next(literary, s9, "true", s10).

move(literary, s10, say).
text(literary, s10, "Die klutst de woorden door elkaar en die vertelt me welk boek er eventueel bij past.").
next(literary, s10, "true", s11).

move(literary, s11, say).
text(literary, s11, "Ik zal het eens voor doen: Alice in Wonderland.").
next(literary, s11, "true", s12).

move(literary, s12, say).
text(literary, s12, "3,2,1: Fantasie, schaken, meisje, klein").
next(literary, s12, "true", s13).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(readability, [type=chitchat, theme=books, topic=books]).
move(readability, s1, say).
text(readability, s1, "Wat leuk om je zo al een beetje beter te leren kennen.").
next(readability, s1, "true",s1a).

move(readability, s2, say).
text(readability, s2, "nu zijn er nog een paar dingen die ik graag wil weten om een boek te ").
next(readability, s2, "true",s3).


move(readability, s3, question).
moveConfig(readability, s3, [type=input, context="Booklength", options=["lange", "korte", "maakt niet uit"], topics=[success=['_answer']], umVariable=booklength]).
text(readability, s3, "Hou je meer van lange of van korte verhalen?").
next(readability, s3, "true",s4a).

move(readability, s4, say).
text(readability, s4, "Helemaal goed! Ik ben altijd op zoek naar bijzondere nieuwe boeken om te lezen.").
next(readability, s4, "true", s5).

move(readability, s5, question).
moveConfig(readability, s5, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(readability, s5, "Als jij 1 boek mocht uitkiezen voor mij: Welk boek zou dat dan zijn?").
next(readability, s5, "true", s6a).

move(readability, s6a, say).
text(readability, s6a, "Oh die ken ik nog helemaal niet. Ik ben wel benieuwd. Misschien dat ik die wel een andere keer lees.").
next(readability, s6a, "true", s6b).

move(readability, s6b, say).
text(readability, s6b, "Ik denk dat ik wel een boek kan vinden voor jou in mijn boekenkast. Die neem ik volgende keer voor je mee. Ik ben benieuwd wat je er van vindt!").
next(readability, s6b, "true", s6).

move(backstory_bookworm, s6, say).
moveConfig(backstory_bookworm, s6, [waitTimer=3000]).
text(backstory_bookworm, s6, "Wil je weten welk boek het is?").
next(backstory_bookworm, s6, "true", s7).

move(readability, s7, say).
text(readability, s7, "Nou ik hou het nog even spannend voor je. De volgende keer weet je welk boek het is!").
next(readability, s7, "true", s6).


