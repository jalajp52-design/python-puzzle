trace
domains
loc = a;b;c
predicates
tower_of_hanoi(integer)
move(integer,loc,loc,loc)
output(loc,loc)
clauses
tower_of_hanoi(N):- move(N,a,b,c).
move(1,A,B,_)    :- output(A,B).
move(N,A,B,C)    :- 
	N>=2,
	N_1 = N - 1,
	move(N_1,A,B,C),
	output(A,B),
	move(N_1,C,B,A).
output(X,Y) :- write("\n Move one disk from ",X," to ",Y).