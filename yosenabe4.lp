#include "yosenabe3.lp".

:- goal(A, G),
   #sum { N, X, Y : target(X, Y, TX, TY), area(TX, TY, A), number(X, Y, N) } != G.