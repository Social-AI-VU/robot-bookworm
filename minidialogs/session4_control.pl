%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	 Session 4: minidialogs for control condition      %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        Chitchat: Dagdromen beroep 	   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
minidialog(dagdromen_beroep, [type=chitchat, theme=personalia, topic=beroep]).

move(dagdromen_beroep, s1, say).
text(dagdromen_beroep, s1, "Soms kijk ik uit het raam en denk ik helemaal niets.").
next(dagdromen_beroep, s1, "true", s2).

move(dagdromen_beroep, s2, say).
text(dagdromen_beroep, s2, "Soms denk ik wel iets.").
next(dagdromen_beroep, s2, "true", s3).

move(dagdromen_beroep, s3, say).
text(dagdromen_beroep, s3, "Dan denk ik na over kleine dingen.").
next(dagdromen_beroep, s3, "true", s4).

move(dagdromen_beroep, s4, say).
text(dagdromen_beroep, s4, "Soms denk ik na over grote dingen.").
next(dagdromen_beroep, s4, "true", s5).

move(dagdromen_beroep, s5, say).
text(dagdromen_beroep, s5, "Dan denk ik na over de toekomst.").
next(dagdromen_beroep, s5, "true", s6).

move(dagdromen_beroep, s6, say).
text(dagdromen_beroep, s6, "Over wat ik allemaal nog wil doen.").
next(dagdromen_beroep, s6, "true", s7).

move(dagdromen_beroep, s7, say).
text(dagdromen_beroep, s7, "Of wat ik later worden wil.").
next(dagdromen_beroep, s7, "true", s8).

move(dagdromen_beroep, s8, question).
moveConfig(dagdromen_beroep, s8, [type=input, context="professions", options=['Dokter', 'Politieagent', 'Influencer', 'Voetballer', 'Leraar', 'Kunstenaar'], fast=yes, topics=[success=['_answer']], umVariable=beroep_van_kind]).
text(dagdromen_beroep, s8, "Wat wil jij later worden?").
next(dagdromen_beroep, s8, "success", s9success1).
next(dagdromen_beroep, s8, "fail", s9fail1).

move(dagdromen_beroep, s9success1, say).
text(dagdromen_beroep, s9success1, "Facinerend!").
next(dagdromen_beroep, s9success1, "true", s9success2).

move(dagdromen_beroep, s9success2, question).
moveConfig(dagdromen_beroep, s9success2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=beroep_van_kind_waarom]).
text(dagdromen_beroep, s9success2, "Wat lijkt je zo leuk om %beroep_van_kind% te worden?").

move(dagdromen_beroep, s9fail1, question).
moveConfig(dagdromen_beroep, s9fail1, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=beroep_van_kind_onbekend]).
text(dagdromen_beroep, s9fail1, "Dat beroep ken ik niet. Wat moet je dan doen?").
next(dagdromen_beroep, s9fail1, "success", s9fail2).
next(dagdromen_beroep, s9fail1, "fail", s9fail2).

move(dagdromen_beroep, s9fail2, say).
text(dagdromen_beroep, s9fail2, "Facinerend! Fijn dat je me dit hebt kunnen leren, ik sla het meteen op").


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	        Chitchat: Youtube filmpjes 2/2 	   	   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%% Jungle %%%%%%%%%%%%%%%%%%%%%%%
minidialog(youtubefilmpjes_jungle, [type=chitchat, theme=youtubefilmpjes, topic=jungle]).
dependencies(youtubefilmpjes_jungle, [[[umVariable=onderwerp_youtubevideo, filter=green, values=["jungle"]]]]).

move(youtubefilmpjes_jungle, s1, say).
next(youtubefilmpjes_jungle, s1, "true", s2).

move(youtubefilmpjes_jungle, s2, say).
text(youtubefilmpjes_jungle, s2, "he %first_name% !").
next(youtubefilmpjes_jungle, s2, "true", s3).

move(youtubefilmpjes_jungle, s3, say).
text(youtubefilmpjes_jungle, s3, "Weet je nog dat we het hadden over YouTube filmpjes?").
next(youtubefilmpjes_jungle, s3, "true", s4).

move(youtubefilmpjes_jungle, s4, say).
text(youtubefilmpjes_jungle, s4, "Ik heb gisteren dat filmpje over de jungle bekeken, zoals je zei!").
next(youtubefilmpjes_jungle, s4, "true", s5).

move(youtubefilmpjes_jungle, s5, say).
text(youtubefilmpjes_jungle, s5, "Het ging over tijgers.").
next(youtubefilmpjes_jungle, s5, "true", s8).

move(youtubefilmpjes_jungle, s8, say).
text(youtubefilmpjes_jungle, s8, "De voice-over in het youtube filmpje vertelde dat tijgers moeten jagen om te eten").
next(youtubefilmpjes_jungle, s8, "true", s9).

move(youtubefilmpjes_jungle, s9, say).
text(youtubefilmpjes_jungle, s9, "Dan kruipen ze door de struiken").
next(youtubefilmpjes_jungle, s9, "true", s10).

move(youtubefilmpjes_jungle, s10, say).
text(youtubefilmpjes_jungle, s10, "En hopen ze dat de andere dieren ze niet zien").
next(youtubefilmpjes_jungle, s10, "true", s11).

move(youtubefilmpjes_jungle, s11, say).
text(youtubefilmpjes_jungle, s11, "De struiken zijn groen").
next(youtubefilmpjes_jungle, s11, "true", s12).

move(youtubefilmpjes_jungle, s12, say).
text(youtubefilmpjes_jungle, s12, "Dus eigenlijk zouden de tijgers ook groen moeten zijn").
next(youtubefilmpjes_jungle, s12, "true", s13).

move(youtubefilmpjes_jungle, s13, say).
text(youtubefilmpjes_jungle, s13, "Maar wat een geluk!").
next(youtubefilmpjes_jungle, s13, "true", s14).

move(youtubefilmpjes_jungle, s14, say).
text(youtubefilmpjes_jungle, s14, "De andere dieren in de jungle zijn kleurenblind!").
next(youtubefilmpjes_jungle, s14, "true", s15).

move(youtubefilmpjes_jungle, s15, say).
text(youtubefilmpjes_jungle, s15, "Die kunnen het verschil niet zien tussen groen en rood of oranje").
next(youtubefilmpjes_jungle, s15, "true", s16).

move(youtubefilmpjes_jungle, s16, say).
text(youtubefilmpjes_jungle, s16, "En daarom lijkt het voor hen net alsof de tijgers groen zijn").
next(youtubefilmpjes_jungle, s16, "true", s17).

move(youtubefilmpjes_jungle, s17, say).
text(youtubefilmpjes_jungle, s17, "Zo kunnen ze zich alsnog in het gras verstoppen").
next(youtubefilmpjes_jungle, s17, "true", s18).

move(youtubefilmpjes_jungle, s18, say).
text(youtubefilmpjes_jungle, s18, "Dat vind ik nou zo bizar slim!").
next(youtubefilmpjes_jungle, s18, "true", s19).

move(youtubefilmpjes_jungle, s19, question).
moveConfig(youtubefilmpjes_jungle, s19, [type=yesno, context='answer_yesno']).
text(youtubefilmpjes_jungle, s19, "Zou jij ook oranje willen zijn als een tijger?").
next(youtubefilmpjes_jungle, s19, "answer_yes", s20ja_oranje_zijn1).
next(youtubefilmpjes_jungle, s19, "answer_no", s20nee_oranje_zijn1).
next(youtubefilmpjes_jungle, s19, "answer_dontknow", s20nee_oranje_zijn1).
next(youtubefilmpjes_jungle, s19, "fail", s20fail_oranje_zijn1).

move(youtubefilmpjes_jungle, s20fail_oranje_zijn1, say).
text(youtubefilmpjes_jungle, s20fail_oranje_zijn1, "Jij hoeft gelukkig niet in het gras te verstoppen").
next(youtubefilmpjes_jungle, s20fail_oranje_zijn1, "true", s20fail_oranje_zijn2).

move(youtubefilmpjes_jungle, s20fail_oranje_zijn2, say).
text(youtubefilmpjes_jungle, s20fail_oranje_zijn2, "Dus het maakt helemaal niet uit welke kleur je bent!").
next(youtubefilmpjes_jungle, s20fail_oranje_zijn2, "true", s20fail_oranje_zijn3).

move(youtubefilmpjes_jungle, s20fail_oranje_zijn3, say).
text(youtubefilmpjes_jungle, s20fail_oranje_zijn3, "En als je een andere kleur wilt zijn kun je altijd een andere trui aandoen of een kleurige broek").
next(youtubefilmpjes_jungle, s20fail_oranje_zijn3, "true", s20fail_oranje_zijn4).

move(youtubefilmpjes_jungle, s20fail_oranje_zijn4, say).
text(youtubefilmpjes_jungle, s20fail_oranje_zijn4, "Dat is handig!").
next(youtubefilmpjes_jungle, s20fail_oranje_zijn4, "true", s20fail_oranje_zijn5).

move(youtubefilmpjes_jungle, s20fail_oranje_zijn5, say).
text(youtubefilmpjes_jungle, s20fail_oranje_zijn5, "Ik zou ook wel verschillende kleuren aan willen").
next(youtubefilmpjes_jungle, s20fail_oranje_zijn5, "true", s21).

move(youtubefilmpjes_jungle, s20ja_oranje_zijn1, say).
text(youtubefilmpjes_jungle, s20ja_oranje_zijn1, "Bizar!").
next(youtubefilmpjes_jungle, s20ja_oranje_zijn1, "true", s20ja_oranje_zijn2).

move(youtubefilmpjes_jungle, s20ja_oranje_zijn2, question).
moveConfig(youtubefilmpjes_jungle, s20ja_oranje_zijn2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(youtubefilmpjes_jungle, s20ja_oranje_zijn2, "Waarom zou jij oranje willen zijn dan?").
next(youtubefilmpjes_jungle, s20ja_oranje_zijn2, "success", s21).
next(youtubefilmpjes_jungle, s20ja_oranje_zijn2, "fail", s21).

move(youtubefilmpjes_jungle, s20nee_oranje_zijn1, say).
text(youtubefilmpjes_jungle, s20nee_oranje_zijn1, "Nee, groot gelijk!").
next(youtubefilmpjes_jungle, s20nee_oranje_zijn1, "true", s20nee_oranje_zijn2).

move(youtubefilmpjes_jungle, s20nee_oranje_zijn2, question).
moveConfig(youtubefilmpjes_jungle, s20nee_oranje_zijn2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(youtubefilmpjes_jungle, s20nee_oranje_zijn2, "Waarom zou jij niet oranje willen zijn dan?").
next(youtubefilmpjes_jungle, s20nee_oranje_zijn2, "success", s21).
next(youtubefilmpjes_jungle, s20nee_oranje_zijn2, "fail", s21).

move(youtubefilmpjes_jungle, s21, say).
text(youtubefilmpjes_jungle, s21, "Ik vond het echt een leuk filmpje!").
next(youtubefilmpjes_jungle, s21, "true", s22).

move(youtubefilmpjes_jungle, s22, say).
text(youtubefilmpjes_jungle, s22, "Ik ben benieuwd wat ik later nog allemaal ga kijken.").

%%%%%%%%%%%%%%%%%%% Noordpool %%%%%%%%%%%%%%%%%%%%%%%
minidialog(youtubefilmpjes_noordpool, [type=chitchat, theme=youtubefilmpjes, topic=noordpool]).
dependencies(youtubefilmpjes_noordpool, [[[umVariable=onderwerp_youtubevideo, filter=green, values=["noordpool"]]]]).

move(youtubefilmpjes_noordpool, s1, say).
next(youtubefilmpjes_noordpool, s1, "true", s2).

move(youtubefilmpjes_noordpool, s2, say).
text(youtubefilmpjes_noordpool, s2, "he %first_name% !").
next(youtubefilmpjes_noordpool, s2, "true", s3).

move(youtubefilmpjes_noordpool, s3, say).
text(youtubefilmpjes_noordpool, s3, "Weet je nog dat we het hadden over YouTube filmpjes?").
next(youtubefilmpjes_noordpool, s3, "true", s4).

move(youtubefilmpjes_noordpool, s4, say).
text(youtubefilmpjes_noordpool, s4, "Ik heb gisteren dat filmpje over de noordpool bekeken, zoals je zei!").
next(youtubefilmpjes_noordpool, s4, "true", s5).

move(youtubefilmpjes_noordpool, s5, say).
text(youtubefilmpjes_noordpool, s5, "Het ging over poolvossen.").
next(youtubefilmpjes_noordpool, s5, "true", s6).

move(youtubefilmpjes_noordpool, s6, say).
text(youtubefilmpjes_noordpool, s6, "Dat zijn witte vossen die dichtbij de noordpool leven").
next(youtubefilmpjes_noordpool, s6, "true", s7).

move(youtubefilmpjes_noordpool, s7, say).
text(youtubefilmpjes_noordpool, s7, "Ze waren heel schattig en heel lief zoals ze door de sneeuw sprongen").
next(youtubefilmpjes_noordpool, s7, "true", s8).

move(youtubefilmpjes_noordpool, s8, say).
text(youtubefilmpjes_noordpool, s8, "Maar weet je wat er toen gebeurde?!").
next(youtubefilmpjes_noordpool, s8, "true", s9).

move(youtubefilmpjes_noordpool, s9, say).
text(youtubefilmpjes_noordpool, s9, "Het werd zomer in het filmpje").
next(youtubefilmpjes_noordpool, s9, "true", s10).

move(youtubefilmpjes_noordpool, s10, say).
text(youtubefilmpjes_noordpool, s10, "En toen kregen alle vosjes een nieuwe zomervacht").
next(youtubefilmpjes_noordpool, s10, "true", s11).

move(youtubefilmpjes_noordpool, s11, say).
text(youtubefilmpjes_noordpool, s11, "Die was niet wit, maar bruin!").
next(youtubefilmpjes_noordpool, s11, "true", s12).

move(youtubefilmpjes_noordpool, s12, say).
text(youtubefilmpjes_noordpool, s12, "Zo leken ze opeens heel anders dan eerst").
next(youtubefilmpjes_noordpool, s12, "true", s13).

move(youtubefilmpjes_noordpool, s13, question).
moveConfig(youtubefilmpjes_noordpool, s13, [type=yesno, context='answer_yesno', umVariable=zomerbruin]).
text(youtubefilmpjes_noordpool, s13, "Word jij ook bruiner in de zomer?").
next(youtubefilmpjes_noordpool, s13, "answer_yes", s14ja_bruin1).
next(youtubefilmpjes_noordpool, s13, "answer_no", s14nee_bruin1).
next(youtubefilmpjes_noordpool, s13, "answer_dontknow", s14nee_bruin1).
next(youtubefilmpjes_noordpool, s13, "fail", s14fail_bruin1).

move(youtubefilmpjes_noordpool, s14ja_bruin1, say).
text(youtubefilmpjes_noordpool, s14ja_bruin1, "Wat gaaf!").
next(youtubefilmpjes_noordpool, s14ja_bruin1, "true", s14ja_bruin2).

move(youtubefilmpjes_noordpool, s14ja_bruin2, say).
text(youtubefilmpjes_noordpool, s14ja_bruin2, "Dan ben jij ook een beetje zoals een poolvosje").
next(youtubefilmpjes_noordpool, s14ja_bruin2, "true", s14ja_bruin3).

move(youtubefilmpjes_noordpool, s14ja_bruin3, say).
text(youtubefilmpjes_noordpool, s14ja_bruin3, "Ik had al ergens gelezen dat mensen soms bruiner worden in de zomer").
next(youtubefilmpjes_noordpool, s14ja_bruin3, "true", s14bruin1).

move(youtubefilmpjes_noordpool, s14fail_bruin1, say).
text(youtubefilmpjes_noordpool, s14fail_bruin1, "Ik hoorde dat mensen soms bruiner worden in de zomer").
next(youtubefilmpjes_noordpool, s14fail_bruin1, "true", s14bruin1).

move(youtubefilmpjes_noordpool, s14bruin1, say).
text(youtubefilmpjes_noordpool, s14bruin1, "Maar dat het ook gevaarlijk kan zijn omdat sommige mensen soms verbranden in de zon!").
next(youtubefilmpjes_noordpool, s14bruin1, "true", s14bruin2).

move(youtubefilmpjes_noordpool, s14bruin2, say).
text(youtubefilmpjes_noordpool, s14bruin2, "Dus je kunt maar je maar beter goed insmeren met zonnenbrand als mens.").
next(youtubefilmpjes_noordpool, s14bruin2, "true", s14bruin3).

move(youtubefilmpjes_noordpool, s14bruin3, say).
text(youtubefilmpjes_noordpool, s14bruin3, "Een beetje zoals ik me soms moet insmeren met olie, omdat ik anders ga roesten").
next(youtubefilmpjes_noordpool, s14bruin3, "true", s14bruin4).

move(youtubefilmpjes_noordpool, s14bruin4, say).
text(youtubefilmpjes_noordpool, s14bruin4, "Roest is ook bruin, maar dat is een heel ander verhaal, denk ik.").
next(youtubefilmpjes_noordpool, s14bruin4, "true", s15).

move(youtubefilmpjes_noordpool, s14nee_bruin1, say).
text(youtubefilmpjes_noordpool, s14nee_bruin1, "Cool!").
next(youtubefilmpjes_noordpool, s14nee_bruin1, "true", s14nee_bruin2).

move(youtubefilmpjes_noordpool, s14nee_bruin2, say).
text(youtubefilmpjes_noordpool, s14nee_bruin2, "Ik blijf ook altijd dezelfde kleur, maakt niet uit welk seizoen het is").
next(youtubefilmpjes_noordpool, s14nee_bruin2, "true", s14nee_bruin3).

move(youtubefilmpjes_noordpool, s14nee_bruin3, say).
text(youtubefilmpjes_noordpool, s14nee_bruin3, "Dan ben jij denk ik geen poolvos").
next(youtubefilmpjes_noordpool, s14nee_bruin3, "true", s14nee_bruin4).

move(youtubefilmpjes_noordpool, s14nee_bruin4, say).
text(youtubefilmpjes_noordpool, s14nee_bruin4, "Net als ik, ik ben dat ook niet").
next(youtubefilmpjes_noordpool, s14nee_bruin4, "true", s15).

move(youtubefilmpjes_noordpool, s15, question).
moveConfig(youtubefilmpjes_noordpool, s15, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(youtubefilmpjes_noordpool, s15, "Wat vind je daarvan?").
next(youtubefilmpjes_noordpool, s15, "success", s16).
next(youtubefilmpjes_noordpool, s15, "fail", s16).

move(youtubefilmpjes_noordpool, s16, say).
text(youtubefilmpjes_noordpool, s16, "Aan het eind van het filmpje waren er ook poolvossenbabies").
next(youtubefilmpjes_noordpool, s16, "true", s17).

move(youtubefilmpjes_noordpool, s17, say).
text(youtubefilmpjes_noordpool, s17, "Die vond ik zo lief, het aller- allerliefst eigenlijk!").
next(youtubefilmpjes_noordpool, s17, "true", s18).

move(youtubefilmpjes_noordpool, s18, say).
text(youtubefilmpjes_noordpool, s18, "Van alle babydieren die ik heb gezien zijn poolvossen nu mijn lievelings").
next(youtubefilmpjes_noordpool, s18, "true", s19).

move(youtubefilmpjes_noordpool, s19, say).
text(youtubefilmpjes_noordpool, s19, "Ik heb nog nooit een robotbaby gezien").
next(youtubefilmpjes_noordpool, s19, "true", s20).

move(youtubefilmpjes_noordpool, s20, say).
text(youtubefilmpjes_noordpool, s20, "Maar robots groeien ook niet, zoals mensen en andere dieren").
next(youtubefilmpjes_noordpool, s20, "true", s21).

move(youtubefilmpjes_noordpool, s21, say).
text(youtubefilmpjes_noordpool, s21, "Toch zou het wel leuk zijn").
next(youtubefilmpjes_noordpool, s21, "true", s22).

move(youtubefilmpjes_noordpool, s22, say).
text(youtubefilmpjes_noordpool, s22, "Vind je niet?").
next(youtubefilmpjes_noordpool, s22, "true", s23).

move(youtubefilmpjes_noordpool, s23, say).
text(youtubefilmpjes_noordpool, s23, "Een baby Hero.").
next(youtubefilmpjes_noordpool, s23, "true", s24).

move(youtubefilmpjes_noordpool, s24, say).
text(youtubefilmpjes_noordpool, s24, "Misschien kan ik daar later over dromen, %first_name% !").

%%%%%%%%%%%%%%%%%%% Zee %%%%%%%%%%%%%%%%%%%%%%%
minidialog(youtubefilmpjes_zee, [type=chitchat, theme=youtubefilmpjes, topic=zee]).
dependencies(youtubefilmpjes_zee, [[[umVariable=onderwerp_youtubevideo, filter=green, values=["zee"]]]]).

move(youtubefilmpjes_zee, s1, say).
next(youtubefilmpjes_zee, s1, "true", s2).

move(youtubefilmpjes_zee, s2, say).
text(youtubefilmpjes_zee, s2, "he %first_name% !").
next(youtubefilmpjes_zee, s2, "true", s3).

move(youtubefilmpjes_zee, s3, say).
text(youtubefilmpjes_zee, s3, "Weet je nog dat we het hadden over YouTube filmpjes?").
next(youtubefilmpjes_zee, s3, "true", s4).

move(youtubefilmpjes_zee, s4, say).
text(youtubefilmpjes_zee, s4, "Ik heb gisteren dat filmpje over de zee bekeken, zoals je zei!").
next(youtubefilmpjes_zee, s4, "true", s5).

move(youtubefilmpjes_zee, s5, say).
text(youtubefilmpjes_zee, s5, "Het ging over een kleine octopus.").
next(youtubefilmpjes_zee, s5, "true", s6).

move(youtubefilmpjes_zee, s6, say).
text(youtubefilmpjes_zee, s6, "Met z'n acht armen").
next(youtubefilmpjes_zee, s6, "true", s7).

move(youtubefilmpjes_zee, s7, say).
text(youtubefilmpjes_zee, s7, "En superveel zuignapjes").
next(youtubefilmpjes_zee, s7, "true", s8).

move(youtubefilmpjes_zee, s8, say).
text(youtubefilmpjes_zee, s8, "Maar weet je wat het allerbijzonderst was?").
next(youtubefilmpjes_zee, s8, "true", s9).

move(youtubefilmpjes_zee, s9, say).
text(youtubefilmpjes_zee, s9, "Dat octopusje kon van kleur veranderen, en zelfs van vorm!").
next(youtubefilmpjes_zee, s9, "true", s10).

move(youtubefilmpjes_zee, s10, say).
text(youtubefilmpjes_zee, s10, "Knap vond ik dat!").
next(youtubefilmpjes_zee, s10, "true", s11).

move(youtubefilmpjes_zee, s11, question).
moveConfig(youtubefilmpjes_zee, s11, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=vormveranderaar]).
text(youtubefilmpjes_zee, s11, "In welke vorm zou jij veranderen als je dat kon?").
next(youtubefilmpjes_zee, s11, "success", s12got_answer_vorm1).
next(youtubefilmpjes_zee, s11, "fail", s12transformers1).

move(youtubefilmpjes_zee, s12got_answer_vorm1, say).
text(youtubefilmpjes_zee, s12got_answer_vorm1, "Oh dat klinkt heel goed!").
next(youtubefilmpjes_zee, s12got_answer_vorm1, "true", s12got_answer_vorm2).

move(youtubefilmpjes_zee, s12got_answer_vorm2, question).
moveConfig(youtubefilmpjes_zee, s12got_answer_vorm2, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=waarom_vorm]).
text(youtubefilmpjes_zee, s12got_answer_vorm2, "Waarom dan, wat zou je dan doen?").
next(youtubefilmpjes_zee, s12got_answer_vorm2, "success", s12got_answer_waarom_vorm1).
next(youtubefilmpjes_zee, s12got_answer_vorm2, "fail", s12transformers1).

move(youtubefilmpjes_zee, s12got_answer_waarom_vorm1, say).
text(youtubefilmpjes_zee, s12got_answer_waarom_vorm1, "Wat goed").
next(youtubefilmpjes_zee, s12got_answer_waarom_vorm1, "true", s12got_answer_waarom_vorm2).

move(youtubefilmpjes_zee, s12got_answer_waarom_vorm2, say).
text(youtubefilmpjes_zee, s12got_answer_waarom_vorm2, "Dat zou ik ook wel willen!").
next(youtubefilmpjes_zee, s12got_answer_waarom_vorm2, "true", s12transformers1).

move(youtubefilmpjes_zee, s12transformers1, say).
text(youtubefilmpjes_zee, s12transformers1, "Ik kan niet echt van vorm veranderen").
next(youtubefilmpjes_zee, s12transformers1, "true", s12transformers2).

move(youtubefilmpjes_zee, s12transformers2, say).
text(youtubefilmpjes_zee, s12transformers2, "Maar er zijn wel robots die van vorm kunnen veranderen!").
next(youtubefilmpjes_zee, s12transformers2, "true", s12transformers3).

move(youtubefilmpjes_zee, s12transformers3, say).
text(youtubefilmpjes_zee, s12transformers3, "Transformers, heten die").
next(youtubefilmpjes_zee, s12transformers3, "true", s12transformers4).

move(youtubefilmpjes_zee, s12transformers4, say).
text(youtubefilmpjes_zee, s12transformers4, "Die vouwen hun armen en benen op en dan worden ze een auto!").
next(youtubefilmpjes_zee, s12transformers4, "true", s12transformers5).

move(youtubefilmpjes_zee, s12transformers5, say).
text(youtubefilmpjes_zee, s12transformers5, "Supercool!").
next(youtubefilmpjes_zee, s12transformers5, "true", s12transformers6).

move(youtubefilmpjes_zee, s12transformers6, say).
text(youtubefilmpjes_zee, s12transformers6, "Eigenlijk was de octopus ook een soort transformer").
next(youtubefilmpjes_zee, s12transformers6, "true", s13).

move(youtubefilmpjes_zee, s13, say).
text(youtubefilmpjes_zee, s13, "Ik vond het echt een leuk filmpje!").
next(youtubefilmpjes_zee, s13, "true", s14).

move(youtubefilmpjes_zee, s14, say).
text(youtubefilmpjes_zee, s14, "Ik ben benieuwd wat ik later nog allemaal ga kijken.").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	     Narrative Dialog: Dromen part 5/5 		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(dromen_conclusie, [type=narrative, thread=dromen, position=5]).

move(dromen_conclusie, s1, say).
text(dromen_conclusie, s1, "Vannacht droomde ik trouwens over een egeltje uit het rò hze bos!").
next(dromen_conclusie, s1, "true", s2).

move(dromen_conclusie, s2, say).
text(dromen_conclusie, s2, "We zaten op een picknickkleed en aten batterijtjes met knoflooksaus").
next(dromen_conclusie, s2, "true", s3).

move(dromen_conclusie, s3, say).
text(dromen_conclusie, s3, "en dronken motorolie met een rietje en een paraplu.").
next(dromen_conclusie, s3, "true", s4).

move(dromen_conclusie, s4, say).
text(dromen_conclusie, s4, "Jij was er ook!").
next(dromen_conclusie, s4, "true", s5).

move(dromen_conclusie, s5, continuator).
next(dromen_conclusie, s5, [[umVariable=lievelingseten_met_p, filter=green, values=["_any"]]], s6eten).
next(dromen_conclusie, s5, "true", s6geen_eten).

move(dromen_conclusie, s6eten, say).
text(dromen_conclusie, s6eten, "Jij at jouw lievelingseten met een p, %lievelingseten_met_p%").
next(dromen_conclusie, s6eten, "true", s8).

move(dromen_conclusie, s6geen_eten, say).
text(dromen_conclusie, s6geen_eten, "Jij at van alles en nog wat").
next(dromen_conclusie, s6geen_eten, "true", s7).

move(dromen_conclusie, s7, say).
text(dromen_conclusie, s7, "Je had ook een drankje.").
next(dromen_conclusie, s7, "true", s8).

move(dromen_conclusie, s8, question).
moveConfig(dromen_conclusie, s8, [type=openend, context='answer_open', inputModality=[speech=1], umVariable=drankje]).
text(dromen_conclusie, s8, "Wat voor een drankje zou je drinken bij een picknick?").
next(dromen_conclusie, s8, "success", s10got_drankje1).
next(dromen_conclusie, s8, "fail", s10got_no_drankje1).

move(dromen_conclusie, s10got_drankje1, say).
text(dromen_conclusie, s10got_drankje1, "Lekker! Doe mij ook maar eentje!").
next(dromen_conclusie, s10got_drankje1, "true", s10got_drankje2).

move(dromen_conclusie, s10got_drankje2, question).
moveConfig(dromen_conclusie, s10got_drankje2, [type=openend, context='answer_open', inputModality=[speech=1]]).
text(dromen_conclusie, s10got_drankje2, "Wat vind je daar lekker aan?").
next(dromen_conclusie, s10got_drankje2, "success", s11).
next(dromen_conclusie, s10got_drankje2, "fail", s11).

move(dromen_conclusie, s10got_no_drankje1, say).
text(dromen_conclusie, s10got_no_drankje1, "Wat dacht je van iets heel kouds?").
next(dromen_conclusie, s10got_no_drankje1, "true", s10got_no_drankje2).

move(dromen_conclusie, s10got_no_drankje2, say).
text(dromen_conclusie, s10got_no_drankje2, "Met ijsklontjes en in een glitterglas").
next(dromen_conclusie, s10got_no_drankje2, "true", s11).

move(dromen_conclusie, s11, say).
text(dromen_conclusie, s11, "De egel en ik hadden een goed picknickgesprek over herinneringen").
next(dromen_conclusie, s11, "true", s12).

move(dromen_conclusie, s12, say).
text(dromen_conclusie, s12, "Met de juiste hoeveelheid fantasie en met herinneringen kan je te gekke dromen maken.").
next(dromen_conclusie, s12, "true", s13).

move(dromen_conclusie, s13, say).
text(dromen_conclusie, s13, "Ik ben daarom erg blij dat jij mij hebt leren dromen!").
next(dromen_conclusie, s13, "true", s14).

move(dromen_conclusie, s14, say).
text(dromen_conclusie, s14, "Zonder jou had ik nooit over al die dingen kunnen dromen").
next(dromen_conclusie, s14, "true", s15).

move(dromen_conclusie, s15, say).
text(dromen_conclusie, s15, "Maar dat heb ik allemaal niet zelf bedacht hoor").
next(dromen_conclusie, s15, "true", s16).

move(dromen_conclusie, s16, say).
text(dromen_conclusie, s16, "Dat zei dat egeltje vannacht tegen me toen ik droomde").

