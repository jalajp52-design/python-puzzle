domains
ilist = integer*

predicates
  wlist(ilist)
  write_n(ilist,integer,integer)

clauses
  wlist(X) :-
        nl,
        write("TYPE N VALUE"),nl,
        readint(N),nl,
        write_n(X, N, 1).

  write_n([H|_],N,N):-
        write(H),nl.
  write_n([_|T],N,C):-
        C < N,
        C1 = C + 1,
        write_n(T,N,C1).