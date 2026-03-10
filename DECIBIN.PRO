predicates
	decibin(integer,string)
clauses
	decibin(0," ").
	decibin(Decimal,binary):-
		Digit = Decimal mod 2,
		str_int (SI,Digit),
		I1 = Decimal div 2,
		decibin(I1,SR),
		concat(SR,SI,binary).