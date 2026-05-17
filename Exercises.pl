% ==========
% EXERCISE 1
% ==========

% Search: cerca un elemento presente nella lista
search(X, cons(X, _)).
search(X, cons(_, Xs)) :- search(X, Xs).

% Search2: cerca se ci sono due occorrenze consecutive dell'elemento nella lista
search2(X, cons(X, cons(X, _))).
search2(X, cons(_, Xs)) :- search2(X, Xs).

% Search_two: cerca se ci sono due occorrenze che hanno un elemento che li separa
search_two(X, cons(X, cons(_, cons(X, _)))).
search_two(X, cons(_, Xs)) :- search_two(X, Xs).

% Search_anytwo: cerca se l'elemento cercato occorre due volte, in qualsiasi posizione
search_anytwo(X, cons(X, Xs)) :- search(X, Xs).
search_anytwo(X, cons(_, Xs)) :- search_anytwo(X, Xs).

% ==========
% EXERCISE 2
% ==========

% Size: contiene il numero di elementi nella lista
size(nil, zero).
size(cons(H, T), s(O)) :- size(T, O).

% Sum_list: somma tutti gli elementi della lista
sum(X, zero, X).
sum(X, s(Y), s(Z)) :- sum(X,Y,Z).
sum_list(nil, zero).
sum_list(cons(H,T), O) :- sum_list(T, W), sum(W, H, O).

% Count: restituisce il numero di occorrenze dell'elemento nella lista
count(List, E, N) :- count(List, E, zero, N).
count(nil, E, N, N).
count(cons(E, T), E, N, M) :- count(T, E, s(N), M).
count(cons(E, T), E2, N, M) :- E \= E2, count(T, E2, N, M).

% Greater: verifica >
greater(s(_), zero).
greater(s(N), s(M)) :- greater(N,M).

% Greater-equal: verifica >=
gequal(zero, zero).
gequal(s(_), zero).
gequal(s(N), s(M)) :- gequal(N,M).

% Max: restituisce il massimo della lista
max(List, Max) :- max(List, zero, Max).
max(nil, M, M).
max(cons(H,T), C, M) :- gequal(H, C), max(T, H, M).
max(cons(H,T), C, M) :- greater(C, H), max(T, C, M).

% Min-max: restituisce il minimo ed il massimo della lista
minmax(cons(H,T), Min, Max) :- minmax(cons(H,T), H, H, Min, Max).
minmax(nil, Min, Max, Min, Max).
minmax(cons(H,T), CMin, CMax, Min, Max) :- greater(H, CMax), minmax(T, CMin, H, Min, Max).
minmax(cons(H,T), CMin, CMax, Min, Max) :- gequal(H, CMin), gequal(CMax, H), minmax(T, CMin, CMax, Min, Max).
minmax(cons(H,T), CMin, CMax, Min, Max) :- greater(CMin, H), minmax(T, H, CMax, Min, Max).

% ==========
% EXERCISE 3
% ==========

% Same: dice se le due liste sono esattamente la stessa
same(nil, nil).
same(cons(H,T1), cons(H,T2)) :- same(T1,T2).

% All-bigger: confronta posizionalmente gli elementi di due liste dicendo se gli elementi della prima sono maggiori di quelli della seconda
all_bigger(cons(H1, nil), cons(H2, nil)) :- greater(H1,H2).
all_bigger(cons(H1,T1), cons(H2,T2)) :- greater(H1,H2), all_bigger(T1,T2).

% Sublist: verifica che gli elementi della lista 1 siano tutti presenti nella lista 2
sublist(nil, _).
sublist(cons(H,T), List) :- search(H, List), sublist(T, List).

% ==========
% EXERCISE 4
% ==========

% Seq: crea una lista a partire da un elemento e dal numero di volte che questo deve essere presente nella lista
seq(zero, _, nil).
seq(s(N), E, cons(E,T)) :- seq(N,E,T).

% SeqR: crea una lista a partire da un elemento (numero di Peano) e costruisce la lista con tutti i valori da N-1 fino a zero (compresi)
seqR(zero, nil).
seqR(s(N),cons(N,T)) :- seqR(N,T).

% Last: inserisce l'elemento specificato in fondo alla lista specificata
last(nil, X, cons(X,nil)).
last(cons(H,T), X, cons(H,R)) :- last(T,X,R).

% SeqR2: crea una lista a partire da un elemento (numero di Peano) e costruisce la lista con tutti i valori da zero fino a N-1 (compresi)
seqR2(zero, nil).
seqR2(s(N), L) :- seqR2(N, L1), last(L1, N, L).

% ==========
% EXERCISE 5
% ==========

% last(List, Last): get the last element of a given list 
last(cons(H,nil), H).
last(cons(H,T), L) :- last(T, L).
% last(cons(a, cons(b, cons(c, nil))), Last) --> Yes, Last/c
% last(cons(b, cons(b, cons(a, nil))), Last) --> Yes, Last/a
% last(nil, Last) --> No 

% map_sum_one(List, Result_list): increment every element of the given list by one 
map_sum_one(cons(H,nil), cons(s(H), nil)).
map_sum_one(cons(H,T), cons(s(H), T1)) :- map_sum_one(T, T1).
% map_sum_one(cons(s(zero), cons(s(s(s(zero))), nil)), List) --> Yes, List/cons(s(s(zero)), cons(s(s(s(s(zero)))), nil))
% map_sum_one(cons(zero, nil), List) --> Yes, List/cons(s(zero), nil)
% map_sum_one(nil, List) --> No

% filter_positive(List, Result_list): filter the list of element, returning only the positive elements
filter_positive(nil, nil).
filter_positive(cons(H,T), cons(H, T1)) :- greater(H, zero), filter_positive(T, T1).
filter_positive(cons(H,T), T1) :- gequal(zero, H), filter_positive(T,T1).
% filter_positive(cons(zero, cons(s(s(s(zero))), cons(zero, nil))), List) --> Yes, List/cons(s(s(s(s(zero)))), nil)
% filter_positive(cons(zero, nil), List) --> Yes, List/nil
% filter_positive(nil, List) --> Yes, List/nil

% count_positive(List, Result): count the number of positive element in the list 
count_positive(List, C) :- filter_positive(List, L1), size(L1, C).
% count_positive(cons(zero, cons(s(s(s(zero))), cons(zero, nil))), Result) --> Yes, Result/s(zero)
% count_positive(cons(zero, nil), Result) --> Yes, Result/zero
% count_positive(nil, Result) --> Yes, Result/zero

% find_positive(List, Result): return the first positive element in the list 
find_positive(List, H) :- filter_positive(List, cons(H,T)).
% find_positive(cons(zero, cons(s(s(s(zero))), cons(zero, nil))), Result) --> Yes, Result/s(s(s(zero)))
% find_positive(cons(zero, nil), Result) --> No
% find_positive(nil, Result) --> No

% Equal: dice se due interi sono ugali
equal(zero, zero).
equal(s(N), s(M)) :- equal(N,M).

% Not_equal: dice se due interi non sono ugali
not_equal(s(_), zero).
not_equal(zero, s(_)).
not_equal(s(N), s(M)) :- not_equal(N,M).

% drop_right(List, N, Result_list): remove the last N elements from the list 
drop_right(nil, _, nil).
drop_right(List, N, nil) :- size(List, S), equal(N, S).
drop_right(cons(H,T), N, cons(H,T1)) :- size(cons(H,T), S), not_equal(N, S), drop_right(T, N, T1).
% drop_right(cons(s(s(zero)), cons(s(zero), cons(zero, nil))), s(s(zero)), Result_list) --> Yes, Result_list / cons(s(s(zero)),nil)
% drop_right(cons(s(s(zero)), cons(s(zero), nil)), s(s(zero)), Result_list) --> Yes, Result_list / nil
% drop_right(nil, s(s(zero)), Result_list) --> Yes, Result_list / nil

% drop_while_positive(List, Result_list): remove elements from top of the list, until the predicate is no more satisfied
drop_while_positive(nil, nil).
drop_while_positive(cons(H,T), Result_list) :- greater(H,zero), drop_while_positive(T, Result_list).
drop_while_positive(cons(H,T), cons(H,T)) :- gequal(zero,H).
% drop_while_positive(cons(s(s(zero)), cons(s(zero), cons(zero, nil))), Result_list) --> Yes, Result_list / cons(zero,nil)
% drop_while_positive(cons(s(s(zero)), nil), Result_list) --> Yes, Result_list / nil
% drop_while_positive(nil, Result_list) --> Yes, Result_list / nil

% partition_positive(List, True_list, False_list): separate positive elements from the others
partition_positive(nil, nil, nil).
partition_positive(cons(H,T), cons(H,True_list), False_list) :- greater(H,zero), partition_positive(T, True_list, False_list).
partition_positive(cons(H,T), True_list, cons(H,False_list)) :- gequal(zero,H), partition_positive(T, True_list, False_list).
% partition_positive(cons(s(s(zero)), cons(s(zero), cons(zero, nil))), True_list, False_list) --> Yes, True_list / cons(s(s(zero)),cons(s(zero),nil)), False_list / cons(zero,nil)
% partition_positive(cons(s(s(zero)), nil), True_list, False_list) --> Yes, True_list / cons(s(s(zero)),nil), False_list / nil
% partition_positive(nil, True_list, False_list) --> Yes, True_list / nil, False_list / nil

% reversed(List, Result_list): reverse the list of elements
reversed(nil, nil).
reversed(cons(H,T), Result_list) :- reversed(T, L1), last(L1, H, Result_list).
% reversed(cons(s(s(zero)), cons(s(zero), cons(zero, nil))), Result_list) --> Yes, Result_list / cons(zero,cons(s(zero),cons(s(s(zero)),nil)))
% reversed(cons(s(s(zero)), nil), Result_list) --> Yes, Result_list / cons(s(s(zero)),nil)
% reversed(nil, Result_list) --> Yes, Result_list / nil

% drop(List, N, Result_list): remove first N elements from top of the list
drop(nil, _, nil).
drop(cons(H,T), zero, cons(H,T)).
drop(cons(H,T), s(N), Result_list) :- drop(T, N, Result_list).
% drop(cons(s(s(zero)), cons(s(zero), cons(zero, nil))), s(s(zero)), Result_list) --> Yes, Result_list / cons(zero,nil)
% drop(cons(s(s(zero)), nil), s(s(zero)), Result_list) --> Yes, Result_list / nil
% drop(nil, s(s(zero)), Result_list) --> Yes, Result_list / nil

% take(List, N, Result_list): take the first N elements from top of the list
take(nil, _, nil).
take(cons(H,T), zero, nil).
take(cons(H,T), s(N), cons(H,Result_list)) :- take(T, N, Result_list).
% take(cons(s(s(zero)), cons(s(zero), cons(zero, nil))), s(s(zero)), Result_list) --> Yes, Result_list / cons(s(s(zero)),cons(s(zero),nil))
% take(cons(s(s(zero)), nil), s(s(zero)), Result_list) --> Yes, Result_list / cons(s(s(zero)),nil)
% take(nil, s(s(zero)), Result_list) --> Yes, Result_list / nil

% zip(List1, List2, Result_list): combine two lists element by element
zip(nil, nil, nil).
zip(cons(H1,T1), cons(H2,T2), cons((H1,H2), Result_list)) :- zip(T1, T2, Result_list).
% zip(cons(s(s(zero)), cons(s(zero), cons(zero, nil))), cons(a, cons(b, cons(c, nil))), Result_list) --> Yes, Result_list / cons((s(s(zero)),a),cons((s(zero),b),cons((zero,c),nil)))
% zip(cons(s(s(zero)), nil), cons(a, nil), Result_list) --> Yes, Result_list / cons((s(s(zero)),a),nil)
% zip(nil, nil, Result_list) --> Yes, Result_list / nil