header('<nav class="navbar mb-5"><div class="navbar-brand listening_icon"></div><div class="navbar-nav ml-auto vu_logo"></div></nav>').
main('<main class="container text-center">~a</main>').
footer('<footer class="fixed-bottom"><p class="lead bg-light text-center speech_text"></p></footer>').

html(Main,Html) :- header(H), main(MT), format(atom(M),MT,[Main]), footer(F),
	atom_concat(H,M,HM), atom_concat(HM,F,Html).

text('<h1 style="font-size:4rem">~a</h1>').
text(Content,Html) :- text(T), format(atom(Html),T,[Content]).

show_math('<h1 style="font-size:4rem">~a x ~a = </h1>').
show_math(Content, Html) :- show_math(Main), format(atom(Html), Main, Content).
show_math_with_answer('<h1 style="font-size:4rem">~a x ~a = ~a</h1>').
show_math_with_answer(Content, Html) :- show_math_with_answer(Main), format(atom(Html), Main, Content).

show_hint('<h2 style="font-size:2rem; font-style:italic; color:grey">~a x ~a = </h2>').
show_hints_right([FirstHint | RestOfHints], Left, [HintHtml | RestOfHtml]) :- show_hint(Hint),  format(atom(HintHtml), Hint, [Left, FirstHint]),
								   show_hints_right(RestOfHints, Left, RestOfHtml).
show_hints_right([], _, []).								  
show_hints_left([FirstHint | RestOfHints], Right, [HintHtml | RestOfHtml]) :- show_hint(Hint),  format(atom(HintHtml), Hint, [FirstHint, Right]),
								   show_hints_left(RestOfHints, Right, RestOfHtml).
show_hints_left([], _, []).
show_math_with_hints([Left, Right], right, Hints, Html) :- show_math(Main), format(atom(MainHtml), Main, [Left, Right]),
					       show_hints_right(Hints, Left, HintsHtmlList), atomic_list_concat(HintsHtmlList, HintsHtml),
					       atom_concat(MainHtml, HintsHtml, Html).
					       
show_math_with_hints([Left, Right], left, Hints, Html) :- show_math(Main), format(atom(MainHtml), Main, [Left, Right]),
					       show_hints_left(Hints, Right, HintsHtmlList), atomic_list_concat(HintsHtmlList, HintsHtml),
					       atom_concat(MainHtml, HintsHtml, Html).					       

show_hint_with_answer('<h2 style="font-size:2rem; font-style:italic; color:grey">~a x ~a = ~a</h2>').
show_hints_with_answer_right([FirstHint | RestOfHints], Left, [FirstAnswer | RestOfAnswers], [HintHtml | RestOfHtml]) :- show_hint_with_answer(Hint),
	format(atom(HintHtml), Hint, [Left, FirstHint, FirstAnswer]), show_hints_with_answer_right(RestOfHints,  Left, RestOfAnswers, RestOfHtml).
show_hints_with_answer_right([], _, _, []).

show_hints_with_answer_left([FirstHint | RestOfHints], Right, [FirstAnswer | RestOfAnswers], [HintHtml | RestOfHtml]) :- show_hint_with_answer(Hint),
	format(atom(HintHtml), Hint, [FirstHint, Right, FirstAnswer]), show_hints_with_answer_left(RestOfHints,  Right, RestOfAnswers, RestOfHtml).
show_hints_with_answer_left([], _, _, []).


show_math_with_hints_with_answers([Left, Right, Answer], right, Hints, HintAnswers, Html) :- show_math_with_answer(Main), format(atom(MainHtml), Main, [Left, Right, Answer]),
					       show_hints_with_answer_right(Hints, Left, HintAnswers, HintsHtmlList), atomic_list_concat(HintsHtmlList, HintsHtml),
					       atom_concat(MainHtml, HintsHtml, Html).
show_math_with_hints_with_answers([Left, Right, Answer], left, Hints, HintAnswers, Html) :- show_math_with_answer(Main), format(atom(MainHtml), Main, [Left, Right, Answer]),
					       show_hints_with_answer_left(Hints, Right, HintAnswers, HintsHtmlList), atomic_list_concat(HintsHtmlList, HintsHtml),
					       atom_concat(MainHtml, HintsHtml, Html).

%% Show hint column
column_row_line('<div class="row"><div class="col-12" style="border-top: 1px solid grey"></div></div>').
column_row_right(El, Html) :- format(atom(Html), '<div class="row"><div class="col-10" style="text-align:right">~a</div></div>', [El]).
column_row_right(El1, El2, Html) :- format(atom(Html), '<div class="row"><div class="col-10" style="text-align:right">~a</div><div class="col-2" style="text-align:right">~a</div></div>', [El1, El2]).
column_row_left(El, Html) :- format(atom(Html), '<div class="row"><div class="col-10" style="text-align:left">~a</div></div>', [El]).
column_row_left(El1, El2, Html) :- format(atom(Html), '<div class="row"><div class="col-10" style="text-align:left">~a</div><div class="col-2" style="text-align:right">~a</div></div>', [El1, El2]).
column_row_sum(Left, Right, Html) :- format(atom(Html), '<div class="row"><div class="col-12" style="text-align:right">~a x ~a = </div></div>', [Left, Right]).
column_row_header(SplitUp, Html) :- length(SplitUp, Size), lastN(['HD', 'TD', 'D', 'H', 'T', 'E'], Size, HeaderList),
    atomic_list_concat(HeaderList, Header), column_row_right(Header, Html).

column_populate_down_num(SplitDownNum, [HSU | TSU], [RowA | RowsA], [RowB | RowsB]) :- 
	column_row_sum(SplitDownNum, HSU, RowA),  column_row_left('&nbsp;', RowB),
	column_populate_down_num(SplitDownNum, TSU, RowsA, RowsB), !.
column_populate_down_num(_, [], [], []).

column_populate_down_num(lastdown, SplitDownNum, [HSU | TSU], [RowA | RowsA], [RowB | RowsB]) :- 
	column_row_sum(SplitDownNum, HSU, RowA),  column_row_left('&nbsp;', RowB), nth0(0, TSU, _),
	column_populate_down_num(lastdown, SplitDownNum, TSU, RowsA, RowsB), !.
column_populate_down_num(lastdown, SplitDownNum, [HSU | []], [RowA | RowsA], [RowB | RowsB]) :- 
	column_row_sum(SplitDownNum, HSU, RowA),  column_row_left('&nbsp;', '+', RowB),
	column_populate_down_num(lastdown, SplitDownNum, [], RowsA, RowsB), !.
column_populate_down_num(_, _, [], [], []).

column_populate_down([HSD | TSD], SplitUp, [RowA | RowsA], [RowB | RowsB]) :-
    column_populate_down_num(HSD, SplitUp, RowA, RowB), column_populate_down(TSD, SplitUp, RowsA, RowsB), !.
column_populate_down([], _, [], []).

column_populate_down(lastdown, [HSD | TSD], SplitUp, [RowA | RowsA], [RowB | RowsB]) :- nth0(0, TSD, _),
    column_populate_down_num(HSD, SplitUp, RowA, RowB), column_populate_down(lastdown, TSD, SplitUp, RowsA, RowsB), !.
column_populate_down(lastdown, [HSD | []], SplitUp, [RowA | RowsA], [RowB | RowsB]) :-
    column_populate_down_num(lastdown, HSD, SplitUp, RowA, RowB), column_populate_down(lastdown, [], SplitUp, RowsA, RowsB), !.
column_populate_down(lastdown, [], _, [], []).

column_populate_down_num_ans(SplitDownNum, [HSU | TSU], [HAns | TAns], [RowA | RowsA], [RowB | RowsB]) :-
	column_row_sum(SplitDownNum, HSU, RowA),  column_row_right(HAns, RowB),
	column_populate_down_num_ans(SplitDownNum, TSU, TAns, RowsA, RowsB), !.
column_populate_down_num_ans(_, [], [], [], []).

column_populate_down_num_ans(lastdown, SplitDownNum, [HSU | TSU], [HAns | TAns], [RowA | RowsA], [RowB | RowsB]) :- nth0(0, TSU, _),
	column_row_sum(SplitDownNum, HSU, RowA),  column_row_right(HAns, RowB),
	column_populate_down_num_ans(lastdown, SplitDownNum, TSU, TAns, RowsA, RowsB), !.
column_populate_down_num_ans(lastdown, SplitDownNum, [HSU | []], [HAns | TAns], [RowA | RowsA], [RowB | RowsB]) :- 
	column_row_sum(SplitDownNum, HSU, RowA),  column_row_right(HAns, '+', RowB),
	column_populate_down_num_ans(lastdown, SplitDownNum, [], TAns, RowsA, RowsB), !.
column_populate_down_num_ans(lastdown, _, [], [], [], []).

column_populate_down_ans([HSD | TSD], SplitUp, [HAns | TAns], [RowA | RowsA], [RowB | RowsB]) :-
    column_populate_down_num_ans(HSD, SplitUp, HAns, RowA, RowB), column_populate_down_ans(TSD, SplitUp, TAns, RowsA, RowsB), !.
column_populate_down_ans([], _, [], [], []).

column_populate_down_ans(lastdown, [HSD | TSD], SplitUp, [HAns | TAns], [RowA | RowsA], [RowB | RowsB]) :- nth0(0, TSD, _),
    column_populate_down_num_ans(HSD, SplitUp, HAns, RowA, RowB), column_populate_down_ans(lastdown, TSD, SplitUp, TAns, RowsA, RowsB), !.
column_populate_down_ans(lastdown, [HSD | []], SplitUp, [HAns | TAns], [RowA | RowsA], [RowB | RowsB]) :-
    column_populate_down_num_ans(lastdown, HSD, SplitUp, HAns, RowA, RowB), column_populate_down_ans([], SplitUp, TAns, RowsA, RowsB), !.
column_populate_down_ans(lastdown, [], _, [], [], []).

column_populate(top, Up, Down, SplitUp, _, HtmlA, HtmlB) :-
    column_row_line(Line), column_row_left('&nbsp;', Empty),
    column_row_right(Up, CUp), column_row_right(Down, 'x', CDown), column_row_header(SplitUp, Header),
	atomic_list_concat([Empty, Empty, Empty], HtmlA),
    atomic_list_concat([Header, CUp, CDown, Line], HtmlB).

column_populate(first, Up, Down, SplitUp, SplitDown, HtmlA, HtmlB) :- nth0(0, SplitDown, SplitDownNum), column_populate_down_num(SplitDownNum, SplitUp, RowAI, RowBI),
    column_row_line(Line), column_row_left('&nbsp;', Empty),
    column_row_right(Up, CUp), column_row_right(Down, 'x', CDown), column_row_header(SplitUp, Header),
    append([Empty, Empty, Empty], RowAI, RowAN),
    append([Header, CUp, CDown, Line], RowBI, RowBN),
    flatten(RowAN, RowA), flatten(RowBN, RowB),
	atomic_list_concat(RowA, HtmlA), atomic_list_concat(RowB, HtmlB).

column_populate(second, Up, Down, SplitUp, SplitDown, HtmlA, HtmlB) :- column_populate_down(SplitDown, SplitUp, RowAI, RowBI),
    column_row_line(Line), column_row_left('&nbsp;', Empty),
    column_row_right(Up, CUp), column_row_right(Down, 'x', CDown), column_row_header(SplitUp, Header),
    append([Empty, Empty, Empty], RowAI, RowAN),
    append([Header, CUp, CDown, Line], RowBI, RowBN),
    flatten(RowAN, RowA), flatten(RowBN, RowB),
	atomic_list_concat(RowA, HtmlA), atomic_list_concat(RowB, HtmlB).

column_populate(full, Up, Down, SplitUp, SplitDown, HtmlA, HtmlB) :- column_populate_down(lastdown, SplitDown, SplitUp, RowAI, RowBI),
    column_row_line(Line), column_row_left('&nbsp;', Empty),
    column_row_right(Up, CUp), column_row_right(Down, 'x', CDown), column_row_header(SplitUp, Header),
    append([Empty, Empty, Empty], RowAI, RowAN),
    append([Header, CUp, CDown, Line], RowBI, RowBII), append(RowBII, [Line], RowBN),
    flatten(RowAN, RowA), flatten(RowBN, RowB),
	atomic_list_concat(RowA, HtmlA), atomic_list_concat(RowB, HtmlB).

column_populate_ans(help, Up, Down, _, SplitUp, SplitDown, HelpAns, HtmlA, HtmlB) :- column_populate_down_ans(SplitDown, SplitUp, HelpAns, RowAI, RowBI),
    column_row_line(Line), column_row_left('&nbsp;', Empty),
    column_row_right(Up, CUp), column_row_right(Down, 'x', CDown), nth0(0, HelpAns, SplitAns), column_row_header(SplitAns, Header),
    append([Empty, Empty, Empty], RowAI, RowAN),
    append([Header, CUp, CDown, Line], RowBI, RowBN),
    flatten(RowAN, RowA), flatten(RowBN, RowB),
	atomic_list_concat(RowA, HtmlA), atomic_list_concat(RowB, HtmlB).

column_populate_ans(full, Up, Down, Ans, SplitUp, SplitDown, HelpAns, HtmlA, HtmlB) :- column_populate_down_ans(lastdown, SplitDown, SplitUp, HelpAns, RowAI, RowBI),
    column_row_line(Line), column_row_left('&nbsp;', Empty),
    column_row_right(Up, CUp), column_row_right(Down, 'x', CDown), num_to_chars(Ans, SplitAns), column_row_header(SplitAns, Header), column_row_right(Ans, CAns),
    append([Empty, Empty, Empty], RowAI, RowAN),
    append([Header, CUp, CDown, Line], RowBI, RowBII), append(RowBII, [Line, CAns], RowBN),
    flatten(RowAN, RowA), flatten(RowBN, RowB),
	atomic_list_concat(RowA, HtmlA), atomic_list_concat(RowB, HtmlB).

show_hint_column(Type, Up, Down, SplitUp, SplitDown, Html) :- column_populate(Type, Up, Down, SplitUp, SplitDown, HtmlA, HtmlB),
    format(atom(Html), '<div class="row" style="font-size:2rem; font-family: monospace;"><div class="col-5">~a</div><div class="col-2">~a</div><div class="col-md-5"></div></div></div>', [HtmlA, HtmlB]).

show_hint_column_answer(Type, Up, Down, Ans, SplitUp, SplitDown, HelpAns, Html) :- column_populate_ans(Type, Up, Down, Ans, SplitUp, SplitDown, HelpAns, HtmlA, HtmlB),
    format(atom(Html), '<div class="row" style="font-size:2rem; font-family: monospace;"><div class="col-5">~a</div><div class="col-2">~a</div><div class="col-5"></div></div></div>', [HtmlA, HtmlB]).
 
%%
img('<img src="~a"/>').
img(Src,Html) :- img(I), format(atom(Html),I,[Src]).

button('<button class="btn btn-primary btn-lg mt-5 ml-3" style="font-size:3rem">~a</button>').
button(Content,Html) :- button(B), format(atom(Html),B,[Content]).

buttons([],Html,Html).
buttons([Curr|Rest],Tmp,Html) :- button(Curr,B), atom_concat(Tmp,B,New), buttons(Rest,New,Html).
buttons(ContentList,Html) :- buttons(ContentList,'',Html).

numberField('<form><input type="number" class="form-control w-25"><input type="submit" class="btn btn-primary" value="Antwoorden"></form>').