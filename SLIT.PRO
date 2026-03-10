domains
list = integer*

predicates

greater_than(integer,integer)
split(integer,list,list,list)

clauses
        split(_,[],[],[]).
        split(X,[Y|Tail],[Y|LthenX],GthenX):-
                                greater_than(X,Y),
                                split(X,Tail,LthenX,GthenX).

        split(X,[Y|Tail],[Y|LthenX],GthenX):-
                                not (greater_than(X,Y) ),
                                split(X,Tail,LthenX,GthenX).
        greater_than(X,Y) :- X > Y.

