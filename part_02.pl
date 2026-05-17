% Size: contiene il numero di elementi nella lista
size(nil, zero).
size(cons(H, T), s(O)) :- size(T, O).

% Sum_list: somma tutti gli elementi della lista
sum(X, zero, X).
sum(X, s(Y), s(Z)) :- sum(X,Y,Z).
sum_list(nil, zero).
sum_list(cons(H,T), O) :- sum_list(T, W), sum(W, H, O).