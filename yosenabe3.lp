#include "yosenabe2.lp".

move_dir(X, Y, TX, TY, DX, DY) :-
    target(X, Y, TX, TY),
    reach(X, Y, DX, DY, TX, TY).

on_segment(X, Y, X, Y) :-
    target(X, Y, _, _).

on_segment(X, Y, TX, TY) :-
    target(X, Y, TX, TY).

on_segment(X, Y, X + DX, Y + DY) :-
    move_dir(X, Y, TX, TY, DX, DY),
    cell(X + DX, Y + DY).

on_segment(X, Y, PX + DX, PY + DY) :-
    move_dir(X, Y, TX, TY, DX, DY),
    on_segment(X, Y, PX, PY),
    PX != TX,
    cell(PX + DX, PY + DY).

on_segment(X, Y, PX + DX, PY + DY) :-
    move_dir(X, Y, TX, TY, DX, DY),
    on_segment(X, Y, PX, PY),
    PY != TY,
    cell(PX + DX, PY + DY).

:- target(X1, Y1, _, _),
   target(X2, Y2, _, _),
   X1 < X2,
   on_segment(X1, Y1, CX, CY),
   on_segment(X2, Y2, CX, CY).

:- target(X1, Y1, _, _),
   target(X2, Y2, _, _),
   X1 == X2,
   Y1 < Y2,
   on_segment(X1, Y1, CX, CY),
   on_segment(X2, Y2, CX, CY).