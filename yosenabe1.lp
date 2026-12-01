dir(1, 0).
dir(-1, 0).
dir(0, 1).
dir(0, -1).

reach(X, Y, DX, DY, X + DX, Y + DY) :-
    number(X, Y, _),
    dir(DX, DY),
    cell(X + DX, Y + DY).

reach(X, Y, DX, DY, NX + DX, NY + DY) :-
    reach(X, Y, DX, DY, NX, NY),
    cell(NX + DX, NY + DY).

1 { target(X, Y, TX, TY) : reach(X, Y, DX, DY, TX, TY), area(TX, TY, _) } 1 :-
    number(X, Y, _).

#show target/4.