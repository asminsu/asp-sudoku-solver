% Please insert the names and email addresses of the group members:
% Asmin Su Deniz, su.deniz@uni-potsdam.de
% Weronika Pawelczyk, weronika.pawelczyk@uni-potsdam.de

row(1..9).
col(1..9).
num(1..9).

subgrid_size(3).

cell(R,C,N) :- initial(R,C,N).

% Jede freie Zelle bekommt genau eine Zahl
1 { cell(R,C,N) : num(N) } 1 :- row(R), col(C), not initial(R,C,_).

% Keine Zahl darf in einer Reihe doppelt vorkommen
:- cell(R,C1,N), cell(R,C2,N), C1 != C2.

% Keine Zahl darf in einer Spalte doppelt vorkommen
:- cell(R1,C,N), cell(R2,C,N), R1 != R2.


% Keine Zahl darf in einem 3x3 Block doppelt vorkommen
:- subgrid_size(S),
   cell(R1,C1,N), cell(R2,C2,N),
   (R1,C1) != (R2,C2),
   ((R1-1)/S* S + (C1-1)/S) = ((R2-1)/S*S + (C2-1)/S).


sudoku(R,C,N) :- cell(R,C,N).

#show sudoku/3.
