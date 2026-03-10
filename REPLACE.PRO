domains
list = integer*
predicates
replace (integer, integer,list,list)
clauses
replace(_,_,[],[]).
replace(X,Y,[X|T1],[Y|T2]):-
                        replace(X,Y,T1,T2).
replace(X,Y,[Z|T1],[Z|T2]) :-
                        not (X=Y),
                        replace(X,Y,T1,T2).
