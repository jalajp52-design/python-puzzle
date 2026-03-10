
include "c:append.pro"


predicates
reverse (list,list)
clauses
reverse([],[]).
reverse([X|Xs],Zs):-
                        reverse(Xs,Ys),
                        append(Ys,[X],Zs).
