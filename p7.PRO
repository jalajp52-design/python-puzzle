domains 
ilist=integer*
predicates 
wlist(ilist); 
write_n(ilist,integer,integer)
clauses
wlist(X):-
nl,
write("type value of n"),
nl,readint(N),nl,
write_n(X,N,1).

% FIX 1 & 2: Changed comma to period (.) and added Cut (!)
write_n([H|_],N,N):-
write(H),!. 

write_n([_|T],N,C):-
C1=C+1,
write_n(T,N,C1).