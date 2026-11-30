%% pl2anntruth - Boolean formula to truth table (the layer before pl2ann)
%% Based on: RENN / pl2ann (Prolog to ANN), mnns
%% Author: Lucian Green, with Claude (Opus 5.5)

run(F, Table) :-
    vars(F, Vs0), sort(Vs0, Vs),
    findall(V, (assign(Vs, Env), evalf(F, Env, V)), Table).

vars(F, Vs) :- F =.. [Op|Args], memberchk(Op, [and, or, xor, not]), !, maplist(vars, Args, Vss), append(Vss, Vs).
vars(X, [X]) :- atom(X).

assign([], []).
assign([X|Xs], [X-V|E]) :- member(V, [0, 1]), assign(Xs, E).

evalf(and(A, B), E, V) :- !, evalf(A, E, VA), evalf(B, E, VB), V is VA /\ VB.
evalf(or(A, B), E, V) :- !, evalf(A, E, VA), evalf(B, E, VB), V is VA \/ VB.
evalf(xor(A, B), E, V) :- !, evalf(A, E, VA), evalf(B, E, VB), V is VA xor VB.
evalf(not(A), E, V) :- !, evalf(A, E, VA), V is 1 - VA.
evalf(X, E, V) :- memberchk(X-V, E).
