%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 		      ROBOT BOOKWORM		           %%%
%%%  	   	  Session 3: Reading Tips 	           %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          	Control	condition		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
move(algemene_leestip, s1, say).
text(algemene_leestip,  s1, "We zijn weer bijna klaar.").
next(algemene_leestip,  s1, "true", s2).

move(algemene_leestip, s2, say).
text(algemene_leestip,  s2, "Maar voor je gaat zou ik je graag een tip willen geven, om het lezen van boek kun nog leuker te maken. ").
next(algemene_leestip,  s2, "true", s3).

move(algemene_leestip, s3, say).
text(algemene_leestip,  s3, "Let goed op, hier komt de tip").
next(algemene_leestip,  s3, "true", s4).

move(algemene_leestip, s4, say).
text_generator(algemene_leestip, s4, book_general_reading_tips).
next(algemene_leestip, s4, "true", s5).

move(algemene_leestip, s5, say).
text(algemene_leestip,  s5, "Ik hoop dat je er wat aan hebt.").

book_general_reading_tips("Kies vooral boeken die je leuk lijken \pau=300\ ").
book_general_reading_tips("Neem de tijd om te lezen en wees geduldig. \pau=300\ ").
book_general_reading_tips("Laat je niet afleiden tijdens het lezen. \pau=300\ ").
book_general_reading_tips("Maak een gewoonte van het lezen van boeken. \pau=300\ ").
book_general_reading_tips("Laat je niet afschrikken door moeilijke woorden. \pau=300\ ").
book_general_reading_tips("Blijf doorgaan met het lezen van boeken, ook al vind je het saai. \pau=300\ ").

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	            Intervention condition		   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%% Tip Diagnose %%%%%%%%%%%%%%%%%%%%%%%%%%
move(gepersonaliseerde_leestip, s1, say).
text(gepersonaliseerde_leestip,  s1, "Ik zou je vandaag graag een tip willen geven om het lezen van boek kun nog leuker te maken.").
next(gepersonaliseerde_leestip,  s1, "true",  s2).

move(gepersonaliseerde_leestip, s2, say).
text(gepersonaliseerde_leestip,  s2, "Ik kom er graag eerst achter, waar jij het beste een tip bij kan gebruiken.").
next(gepersonaliseerde_leestip,  s2, "true",  s3).

move(gepersonaliseerde_leestip, s3, question).
moveConfig(gepersonaliseerde_leestip, s3, [type=yesno, context='answer_yesno', umVariable=tip_check_concentration]).
text(gepersonaliseerde_leestip, s3, "Heb je soms moeite om je te concentreren bij het lezen?").
next(gepersonaliseerde_leestip, s3, 'answer_yes', s4concentration).
next(gepersonaliseerde_leestip, s3, 'answer_no', s4n).
next(gepersonaliseerde_leestip, s3, 'answer_dontknow', s4dn).
next(gepersonaliseerde_leestip, s3, 'fail', s4dn).

move(gepersonaliseerde_leestip, s4n, say).
text(gepersonaliseerde_leestip,  s4n, "Fijn, een geconcentreerde lezer dus!").
next(gepersonaliseerde_leestip,  s4n, "true",  s5).

move(gepersonaliseerde_leestip, s4dn, say).
text(gepersonaliseerde_leestip,  s4dn, "Oké").
next(gepersonaliseerde_leestip,  s4dn, "true",  s5).

move(gepersonaliseerde_leestip, s5, question).
moveConfig(gepersonaliseerde_leestip, s5, [type=yesno, context='answer_yesno', umVariable=tip_check_unclear_words]).
text(gepersonaliseerde_leestip, s5, "Komt het vaak voor je dat 1 of meerdere woorden uit het boek niet begrijpt?").
next(gepersonaliseerde_leestip, s5, 'answer_yes', s6words).
next(gepersonaliseerde_leestip, s5, 'answer_no', s6n).
next(gepersonaliseerde_leestip, s5, 'answer_dontknow', s6dn).
next(gepersonaliseerde_leestip, s5, 'fail', s6dn).

move(gepersonaliseerde_leestip, s6n, say).
text(gepersonaliseerde_leestip,  s6n, "Een woordkunstenaar, ik hoor het al.").
next(gepersonaliseerde_leestip,  s6n, "true",  s7).

move(gepersonaliseerde_leestip, s6dn, say).
text(gepersonaliseerde_leestip,  s6dn, "Prima").
next(gepersonaliseerde_leestip,  s6dn, "true",  s7).

move(gepersonaliseerde_leestip, s7, question).
moveConfig(gepersonaliseerde_leestip, s7, [type=yesno, context='answer_yesno', umVariable=tip_check_boring]).
text(gepersonaliseerde_leestip, s7, "Vind je boeken snel saai worden tijdens het lezen?").
next(gepersonaliseerde_leestip, s7, 'answer_yes', s8saai).
next(gepersonaliseerde_leestip, s7, 'answer_no', s8n).
next(gepersonaliseerde_leestip, s7, 'answer_dontknow', s8dn).
next(gepersonaliseerde_leestip, s7, 'fail', s8dn).

move(gepersonaliseerde_leestip, s8n, say).
text(gepersonaliseerde_leestip,  s8n, "Super!").
next(gepersonaliseerde_leestip,  s8n, "true",  s9friend).

move(gepersonaliseerde_leestip, s8dn, say).
text(gepersonaliseerde_leestip,  s8dn, "Ik snap het.").
next(gepersonaliseerde_leestip,  s8dn, "true",  s9friend).


%%%%%%%%%%%%%%%%%%%%%% Tips %%%%%%%%%%%%%%%%%%%%%%%%%%

%%% Concentratie %%%

move(gepersonaliseerde_leestip, s4concentration, say).
text(gepersonaliseerde_leestip,  s4concentration, "Concentreren kan soms ook heel lastig zijn.").
next(gepersonaliseerde_leestip,  s4concentration, "true",  s5con).

move(gepersonaliseerde_leestip, s5con, say).
text(gepersonaliseerde_leestip,  s5con, "Vind je het dan lastig om voor langere tijd door te lezen, of").
next(gepersonaliseerde_leestip,  s5con, "true",  s6con).

move(gepersonaliseerde_leestip, s6con, say).
text(gepersonaliseerde_leestip,  s6con, "raak je makkelijk afgeleid door dingen om je heen, zoals pratende mensen of je telefoon, of").
next(gepersonaliseerde_leestip,  s6con, "true",  s7con).

move(gepersonaliseerde_leestip, s7con, say).
text(gepersonaliseerde_leestip,  s7con, "word je snel moe tijdens het lezen?").
next(gepersonaliseerde_leestip,  s7con, "true",  s8con).

move(gepersonaliseerde_leestip, s8con, question).
moveConfig(gepersonaliseerde_leestip, s8con, [type=input, context='tip_concentration', options=['doorlezen', 'afgeleid', 'moe'], fast=yes, umVariable=tip_concentration_which, defaultAnswer='afgeleid']).
text(gepersonaliseerde_leestip, s8con, "Waar heb jij het meeste last van? Dat je makkelijk afgeleid of juist snel moe word. Of doorlezen lastig vind.").
next(gepersonaliseerde_leestip, s8con, "success", s9con).
next(gepersonaliseerde_leestip, s8con, "fail", s9con).

move(gepersonaliseerde_leestip, s9con, say).
text(gepersonaliseerde_leestip,  s9con, "Even nadenken welke tip ik je ga geven.").
leds(gepersonaliseerde_leestip, s9con, direct, "eyes", "rotate", ['paars'], 500).
next(gepersonaliseerde_leestip,  s9con, "true",  s10con).

move(gepersonaliseerde_leestip, s10con, say).
text(gepersonaliseerde_leestip,  s10con, "Ik weet het.").
leds(gepersonaliseerde_leestip, s10con, reset).
next(gepersonaliseerde_leestip,  s10con, "true",  s11con).

move(gepersonaliseerde_leestip, s11con, continuator).
next(gepersonaliseerde_leestip, s11con, [[umVariable=tip_concentration_which, filter=green, values=["doorlezen"]]], s11con_doorlezen).
next(gepersonaliseerde_leestip, s11con, [[umVariable=tip_concentration_which, filter=green, values=["afgeleid"]]], s11con_afgeleid).
next(gepersonaliseerde_leestip, s11con, [[umVariable=tip_concentration_which, filter=green, values=["moe"]]], s11con_moe).
next(gepersonaliseerde_leestip, s11con, "true", s11con_afgeleid).

move(gepersonaliseerde_leestip, s11con_doorlezen, say).
text(gepersonaliseerde_leestip, s11con_doorlezen, "Begin gewoon eens met een klein stukje lezen, zoals bijvoorbeeld 10 minuten per dag.").
next(gepersonaliseerde_leestip, s11con_doorlezen, "true",  s12con_doorlezen).

move(gepersonaliseerde_leestip, s12con_doorlezen, say).
text(gepersonaliseerde_leestip, s12con_doorlezen, "Als dat goed gaat kun je steeds iets langer gaan lezen. \pau=400\ ").
next(gepersonaliseerde_leestip, s12con_doorlezen, "true",  s13).

move(gepersonaliseerde_leestip, s11con_afgeleid, say).
text(gepersonaliseerde_leestip, s11con_afgeleid, "Ga op een rustige plek zitten waar je zonder afleiding kunt lezen, bijvoorbeeld je slaapkamer of een bibliotheek.").
next(gepersonaliseerde_leestip, s11con_afgeleid, "true",  s12con_afgeleid).

move(gepersonaliseerde_leestip, s12con_afgeleid, say).
text(gepersonaliseerde_leestip, s12con_afgeleid, "Als je vaak afgeleid wordt door je telefoon of tè blèet, zet deze dan op stil en leg hem in een andere ruimte neer. \pau=400\ ").
next(gepersonaliseerde_leestip, s12con_afgeleid, "true",  s13).

move(gepersonaliseerde_leestip, s11con_moe, say).
text(gepersonaliseerde_leestip, s11con_moe, "Als je moe begint te worden tijdens het lezen en je merkt dat je concentratie afneemt, neem dan een korte pauze en doe even iets anders, voordat je weer verder gaat met je boek.").
next(gepersonaliseerde_leestip, s11con_moe, "true",  s12con_moe).

move(gepersonaliseerde_leestip, s12con_moe, say).
text(gepersonaliseerde_leestip, s12con_moe, "Je zult merken dat dit wonderen doet! \pau=400\ ").
next(gepersonaliseerde_leestip, s12con_moe, "true",  s13).

%%% Moeilijke woorden %%%
move(gepersonaliseerde_leestip, s6words, say).
text(gepersonaliseerde_leestip, s6words, "Snap ik, soms zijn woorden ook gewoon moeilijk.").
next(gepersonaliseerde_leestip, s6words, "true",  s7words).

move(gepersonaliseerde_leestip, s7words, say).
text(gepersonaliseerde_leestip, s7words, "Ik weet niet altijd hoe ik ze moet uitspreken.").
next(gepersonaliseerde_leestip, s7words, "true",  s8words).

move(gepersonaliseerde_leestip, s8words, say).
text(gepersonaliseerde_leestip, s8words, "Die woorden hè, snap je niet wat ze betekenen, of. vind je vooral lange woorden moeilijk, of. vind je het moeilijk om hulp te vragen?").
next(gepersonaliseerde_leestip, s8words, "true",  s9words).

% Omgaan met onbekende woorden tijdens het lezen van boeken
move(gepersonaliseerde_leestip, s9words, question).
moveConfig(gepersonaliseerde_leestip, s9words, [type=input, context='tip_unclear_words', options=['betekenis', 'lange woorden', 'hulp vragen'], fast=yes, umVariable=tip_unclear_words_which]).
text(gepersonaliseerde_leestip, s9words, "Wat vind jij het moeilijkst? De betekenis van een woord, lange woorden, of hulp vragen?").
next(gepersonaliseerde_leestip, s9words, "success", s10words).
next(gepersonaliseerde_leestip, s9words, "fail", s10words).

move(gepersonaliseerde_leestip, s10words, say).
text(gepersonaliseerde_leestip,  s10words, "Even nadenken welke tip ik je ga geven.").
leds(gepersonaliseerde_leestip, s10words, direct, "eyes", "rotate", ['paars'], 500).
next(gepersonaliseerde_leestip,  s10words, "true", s11words).

move(gepersonaliseerde_leestip, s11words, say).
text(gepersonaliseerde_leestip,  s11words, "Ik weet het.").
leds(gepersonaliseerde_leestip, s11words, reset).
next(gepersonaliseerde_leestip,  s11words, "true",  s12words).

move(gepersonaliseerde_leestip, s12words, continuator).
next(gepersonaliseerde_leestip, s12words, [[umVariable=tip_unclear_words_which, filter=green, values=["betekenis"]]], s12words_betekenis).
next(gepersonaliseerde_leestip, s12words, [[umVariable=tip_unclear_words_which, filter=green, values=["lange woorden"]]], s12words_lange).
next(gepersonaliseerde_leestip, s12words, [[umVariable=tip_unclear_words_which, filter=green, values=["lange"]]], s12words_lange).
next(gepersonaliseerde_leestip, s12words, [[umVariable=tip_unclear_words_which, filter=green, values=["hulp vragen"]]], s12words_hulp).
next(gepersonaliseerde_leestip, s12words, [[umVariable=tip_unclear_words_which, filter=green, values=["hulp"]]], s12words_hulp).
next(gepersonaliseerde_leestip, s12words, "true", s12words_betekenis).

% Betekenis
move(gepersonaliseerde_leestip, s12words_betekenis, say).
text(gepersonaliseerde_leestip, s12words_betekenis, "Wanneer je een woord tegenkomt dat je niet kent, probeer dan niet in paniek te raken. Kijk goed naar de woorden en zinnen eromheen om te zien of die je aanwijzingen geven over de betekenis ervan.").
next(gepersonaliseerde_leestip, s12words_betekenis, "true",  s13words_betekenis).

move(gepersonaliseerde_leestip, s13words_betekenis, say).
text(gepersonaliseerde_leestip, s13words_betekenis, "Door goed te kijken naar de rest van de zinnen, kun je vaak ontdekken wat het woord betekent! \pau=400\ ").
next(gepersonaliseerde_leestip, s13words_betekenis, "true",  s14words_betekenis).

move(gepersonaliseerde_leestip, s14words_betekenis, say).
text(gepersonaliseerde_leestip, s14words_betekenis, "En vergeet vooral niet dat het helemaal niet erg is als je bepaalde woorden niet kent, maar blijf wel oefenen.").
next(gepersonaliseerde_leestip, s14words_betekenis, "true",  s15words_betekenis).

move(gepersonaliseerde_leestip, s15words_betekenis, say).
text(gepersonaliseerde_leestip, s15words_betekenis, "Hoe meer je leest, hoe meer woorden je leert! \pau=400\ ").
next(gepersonaliseerde_leestip, s15words_betekenis, "true",  s13).

%Lange woorden
move(gepersonaliseerde_leestip, s12words_lange, say).
text(gepersonaliseerde_leestip, s12words_lange, "Als een woord erg lang of ingewikkeld lijkt, probeer het dan in kleinere delen op te delen.").
next(gepersonaliseerde_leestip, s12words_lange, "true",  s13words_lange).

move(gepersonaliseerde_leestip, s13words_lange, say).
text(gepersonaliseerde_leestip, s13words_lange, "Het begrijpen van deze kleinere delen kan je soms helpen het hele woord te begrijpen. \pau=400\ ").
next(gepersonaliseerde_leestip, s13words_lange, "true",  s14words_lange).

move(gepersonaliseerde_leestip, s14words_lange, say).
text(gepersonaliseerde_leestip, s14words_lange, "En vergeet vooral niet dat het helemaal niet erg is als je bepaalde lange woorden niet meteen snapt, maar blijf wel oefenen;").
next(gepersonaliseerde_leestip, s14words_lange, "true",  s15words_lange).

move(gepersonaliseerde_leestip, s15words_lange, say).
text(gepersonaliseerde_leestip, s15words_lange, "Hoe meer je leest, hoe beter je erin wordt! \pau=400\ ").
next(gepersonaliseerde_leestip, s15words_lange, "true",  s13).

% Hulp vragen
move(gepersonaliseerde_leestip, s12words_hulp, say).
text(gepersonaliseerde_leestip, s12words_hulp, "Als je het niet fijn vindt om hulp te vragen probeer dan eerst de betekenis eens op te zoeken in een woordenboek of op internet.").
next(gepersonaliseerde_leestip, s12words_hulp, "true",  s13words_hulp).

move(gepersonaliseerde_leestip, s13words_hulp, say).
text(gepersonaliseerde_leestip, s13words_hulp, "Maar mocht dat niet lukken dan hoef je echt niet bang te zijn om toch hulp te zoeken! \pau=400\ ").
next(gepersonaliseerde_leestip, s13words_hulp, "true",  s14words_hulp).

move(gepersonaliseerde_leestip, s14words_hulp, say).
text(gepersonaliseerde_leestip, s14words_hulp, "Iedereen komt wel eens woorden tegen die hij of zij niet kent, dat is niets om je voor te schamen!").
next(gepersonaliseerde_leestip, s14words_hulp, "true",  s15words_hulp).

move(gepersonaliseerde_leestip, s15words_hulp, say).
text(gepersonaliseerde_leestip, s15words_hulp, "Vraag bijvoorbeeld hulp aan de juf of meester, je ouders of zelfs een vriend of vriendin, ik weet zeker dat zij je willen helpen! \pau=400\ ").
next(gepersonaliseerde_leestip, s15words_hulp, "true",  s13).


%%% Saai %%%

move(gepersonaliseerde_leestip, s8saai, say).
text(gepersonaliseerde_leestip,  s8saai, "Even nadenken welke tip ik je ga geven.").
leds(gepersonaliseerde_leestip, s8saai, direct, "eyes", "rotate", ['paars'], 500).
next(gepersonaliseerde_leestip,  s8saai, "true",  s9saai).

move(gepersonaliseerde_leestip, s9saai, say).
text(gepersonaliseerde_leestip,  s9saai, "Ik weet het.").
leds(gepersonaliseerde_leestip, s9saai, reset).
next(gepersonaliseerde_leestip,  s9saai, "true",  s10saai).

move(gepersonaliseerde_leestip, s10saai, say).
text(gepersonaliseerde_leestip,  s10saai, "Probeer tijdens het lezen de scènes en personages in je gedachten voor te stellen, het verhaal zal dan een stuk echter en spannender aanvoelen!").
next(gepersonaliseerde_leestip,  s10saai, "true",  s11saai).

move(gepersonaliseerde_leestip, s11saai, say).
text(gepersonaliseerde_leestip,  s11saai, "Laat je fantasie de vrije loop! \pau=400\ ").
next(gepersonaliseerde_leestip,  s11saai, "true",  s13).


%%% Fallback: leesvriend %%%

move(gepersonaliseerde_leestip, s9friend, say).
text(gepersonaliseerde_leestip,  s9friend, "Even nadenken welke tip ik je ga geven.").
leds(gepersonaliseerde_leestip, s9friend, direct, "eyes", "rotate", ['paars'], 500).
next(gepersonaliseerde_leestip,  s9friend, "true",  s10friend).

move(gepersonaliseerde_leestip, s10friend, say).
text(gepersonaliseerde_leestip,  s10friend, "Ik weet het.").
leds(gepersonaliseerde_leestip, s10friend, reset).
next(gepersonaliseerde_leestip,  s10friend, "true",  s11friend).

move(gepersonaliseerde_leestip, s11friend, say).
text(gepersonaliseerde_leestip,  s11friend, "Zoek een leesmaatje. Vraag een van je vriendjes, vriendinnetjes of een familielid om hetzelfde boek te lezen als jij, zodat je er sámen over kunt praten.").
next(gepersonaliseerde_leestip,  s11friend, "true",  s12friend).

move(gepersonaliseerde_leestip, s12friend, say).
text(gepersonaliseerde_leestip,  s12friend, "Het is alsof je je eigen boekenclubje hebt. \pau=400\ ").
next(gepersonaliseerde_leestip,  s12friend, "true",  s13).

% Afronding
move(gepersonaliseerde_leestip, s13, say).
text(gepersonaliseerde_leestip,  s13, "Dat was de tip. Ik hoop dat je er wat aan hebt.").