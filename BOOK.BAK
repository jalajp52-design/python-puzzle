domains
  name = string
  title = string

predicates
  author(name, title)
  find_all_books(name)

clauses
  author("jane", "book1").
  author("mary", "book2").
  author("john", "book3").
  author("jane", "book4").

  find_all_books(Name) :-
        author(Name, Book),
        write(Book), nl,
        fail.

  find_all_books(_).