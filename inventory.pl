:- (exists_file('temp.pl') -> consult('temp.pl') ; true).

% TOTAL
total_inventory(Total) :-
    findall(Q, item(_, Q, _), L),
    sum_list(L, Total).

% SPOILAGE
spoilage(Item, Spoiled) :-
    item(Item, Q, R),
    Spoiled is Q * R.

% LOW STOCK
low_stock(Item) :-
    item(Item, Q, _),
    Q < 50.

% HIGH SPOILAGE
high_spoilage(Item) :-
    item(Item, _, R),
    R >= 0.2.

% RESTOCK SUGGESTION
restock(Item, Amount) :-
    item(Item, Q, _),
    Q < 50,
    Amount is 100 - Q.

% MAIN OUTPUT
main :-
    total_inventory(T),
    write('=== INVENTORY SUMMARY ==='), nl,
    write('Total Units: '), writeln(T), nl,

    write('--- High Spoilage Items ---'), nl,
    forall(high_spoilage(N), writeln(N)), nl,

    write('--- Low Stock ---'), nl,
    forall(low_stock(N), writeln(N)), nl,

    write('--- Restock Suggestions ---'), nl,
    forall(restock(N, A),
        (write(N), write(' -> Add: '), writeln(A))
    ), nl.