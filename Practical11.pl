% --- Sum of List Elements (sumlist) ---

% Predicate: sumlist(L, S)
% S is the sum of all numerical elements in the list L.

% 1. Base Case:
% The sum of an empty list is 0.
sumlist([], 0).

% 2. Recursive Case:
% Decompose the list into Head (H) and Tail (T).
sumlist([H|T], S) :-
    % Recursively find the sum of the Tail (S_tail).
    sumlist(T, S_tail),
    % The total sum (S) is the Head (H) plus the Tail Sum (S_tail).
    S is H + S_tail.
