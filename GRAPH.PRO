domains
        ilist = integer*
predicates
        graph(ilist)
        graph1(integer,ilist)
clauses
        graph(L):-
                clearwindow,
                Row = 1,
                graph1(Row, L).
        graph1(_,[]) :- nl,
                        readchar(_).
        graph1(Row, [H|T]):-
                        H1=H+5,
                        cursor(Row,H1),
                        write("*"),
                        Row1=Row+1,
                        graph1(Row1,T).
