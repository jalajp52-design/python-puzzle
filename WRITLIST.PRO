domains
        ilist = integer

predicates
        wlist(ilist)
        write_n (ilist,integer,integer)
clauses
        wlist (X) :-
                nl,
                write("Type in the value of N"), nl,
                readint(N),nl,
                write_n(X,N,0), nl.
        write_n (X,N,N) :-
                nl,
                write_n(X,N,0).
        
        write_n(X,N,N):-nl,
                write_n(X,N,0).

        write_n( [H | Tail],N,N1 ) :- not (N=N1),
                                N2 = N1+1,
                                write(H, " "),
                                write_n(Tail,N,N2).
                                write_n([],_,_).


