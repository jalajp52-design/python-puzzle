predicates
  fibo(integer, integer)

clauses
  fibo(0, 0).
  fibo(1, 1).
  fibo(N, X) :-
        N > 1,
        N1 = N - 1,
        N2 = N - 2,
        fibo(N1, X1),
        fibo(N2, X2),
        X = X1 + X2.