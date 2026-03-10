domains
        Usercode, Password = symbol

predicates
        login
        check_pass
        user_data(symbol,symbol)

clauses
        login :-
                clearwindow,
                check_pass.
        login :-
                write("Invalid Login\n"), nl,
                check_pass.

        check_pass :-
                write("Type Usercode:  \n"),
                readln(Usercode), nl,
                write("Type Password:  \n"),
                readln(Password),
                user_data(Usercode, Password).

                user_data("Rathore", "Dharmesh").
                user_data("Shah","Shruti").

