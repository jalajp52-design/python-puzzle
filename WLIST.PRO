domains
ilist = integer*
predicates
wlist1(ilist)

clauses
wlist1 ([]).
wlist1 ([H|Tail]) :-
                write (H),
                nl,
                wlist1 (Tail).
                
