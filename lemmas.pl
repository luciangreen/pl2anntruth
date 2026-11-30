% Machine-checked lemmas for pl2anntruth: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(size_is_power_of_two).
lemma_name(negation_complements).
lemma_name(double_negation).

lemma(size_is_power_of_two, F, T) :- vars(F, V0), sort(V0, V), length(V, N), Len is 2^N, length(T, Len).
% semantic negation: table(not F) is the pointwise complement of table(F)
lemma(negation_complements, F, T) :- run(not(F), TN), maplist(compl, T, TN).
% double negation is the identity on tables
lemma(double_negation, F, T) :- run(not(not(F)), T2), T2 == T.
compl(X, Y) :- Y =:= 1 - X.
