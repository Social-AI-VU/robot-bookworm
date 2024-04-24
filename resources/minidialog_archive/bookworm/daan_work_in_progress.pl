minidialog(workinprogress, [type=chitchat, theme=personalia, topic=general]).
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

move(personal, s5, say).
text(personal, s5, "Dat is inderdaad een mooi dier. Ik las laatst trouwens een boek waar %animal% in voor kwam.").
next(personal, s5, "true", s6).

move(personal, s6, say).
text(personal, s6, "Dat was echt een goed verhaal.").
next(personal, s6, "true", s6).

move(personal, s6, say).
text(personal, s6, "Ik ben even vergeten hoe het heet.").
next(personal, s6, "true", s7).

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
text(literary, s5boek, "Er zijn natuurlijk ook heel veel soorten boeken. Bijvoorbeeld avonturenboeken, griezelboeken, informatieboeken en noem maar op.").
next(literary, s5boek, "true", s6boek).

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

move(readability, s6, say).
moveConfig(readability, s6, [waitTimer=3000]).
text(readability, s6, "Wil je weten welk boek het is?").
next(readability, s6, "true", s7).

move(readability, s7, say).
text(readability, s7, "Nou ik hou het nog even spannend voor je. De volgende keer weet je welk boek het is!").
next(readability, s7, "true", s6). 