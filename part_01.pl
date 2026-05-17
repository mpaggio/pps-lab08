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