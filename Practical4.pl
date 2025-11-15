% --- Sum of Two Numbers in Prolog ---

% Predicate: sum(Number1, Number2, Result)
% Calculates the sum of Number1 and Number2, unifying the result with Result.

% The 'is' operator forces the evaluation of the arithmetic expression on the right
% and unifies the result with the variable on the left.
sum(N1, N2, R) :-
    R is N1 + N2.
