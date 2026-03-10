domains
  loc = a;b;c

predicates
  tower(integer)
  move(integer, loc, loc, loc)
  output(loc, loc)

clauses
  tower(N) :- move(N, a, b, c).

  move(1, A, B, _) :- output(A, B).

  move(N, A, B, C) :- N > 1,
      N1 = N - 1,
      move(N1, A, C, B),
      output(A, B),
      move(N1, C, B, A).

  output(X, Y) :- write("\nmove disk from "), write(X), write(" to "), write(Y).

goal
  tower(3).