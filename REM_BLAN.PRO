predicates
        rem_blanks
clauses
        rem_blanks :-
                readchar(C),
                char_int (C,N),
                N=27,
                exit
                ;
                N=32,
                rem_blanks
                ;
                write (),
                rem_blanks.



