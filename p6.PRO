domains
list = integer*

predicates
reverse(list, list)
rev_acc(list, list, list)

clauses
reverse(OriginalList, ReversedList) :- 
    rev_acc(OriginalList, [], ReversedList).

rev_acc([], Accumulator, Accumulator).

rev_acc([H|T], Accumulator, ReversedList) :- 
    rev_acc(T, [H|Accumulator], ReversedList).