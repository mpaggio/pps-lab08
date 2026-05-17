% Successione:
succ(X, s(X)).

% Somma:
sum(X, zero, X).
sum(A,s(B),s(O)) :- sum(A,B,O).

% Moltiplicazione:
mul(S, zero, zero).
mul(A, s(B), O) :- mul(A,B,W), sum(A, W, O).

% Fattoriale: 4! = 4*3*2*1 = 24 --> N! = N * factorial(N-1) 
factorial(zero, s(zero)).
factorial(s(N), O) :- factorial(N, W), mul(s(N),W,O).

% Appunti:
% - Per definire delle funzioni booleane, non c'è bisogno di specificare il tipo di ritorno (ex. Boolean), poichè di suo restituisce solamente i valori che rispettano la regola definita.
% - Si descrive solamente ciò che è vero e ciò che non rispetta la regola, semplicemente non viene restituito fra i risultati.
greater(s(_), zero).
greater(s(N), s(M)) :- greater(N,M).

% Lista di elementi:
element(E, cons(E, _)).
element(E, cons(_, T)) :- element(E, T).