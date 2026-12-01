#include "yosenabe1.lp".

area_populated(A) :-
    target(_, _, TX, TY),
    area(TX, TY, A).

:- area(_, _, A), not area_populated(A).