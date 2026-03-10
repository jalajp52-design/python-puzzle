domains
    numbers=integer
predicates
  fact(integer,integer)

clauses
  fact(1,1).
  fact(X,N):-
      Y=X-1,
      fact(Y,N1),
      N=X*N1.