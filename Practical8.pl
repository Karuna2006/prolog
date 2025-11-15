% --- Power Calculation in Prolog ---

% Predicate: power(Num, Pow, Ans)
% Calculates Ans = Num raised to the power of Pow.
% Assumes Pow is a non-negative integer.

% 1. Base Case: Any number (Num) raised to the power of 0 is 1.
power(_, 0, 1).

% 2. Recursive Case:
% Num^Pow = Num * Num^(Pow-1)
power(Num, Pow, Ans) :-
    % Guard condition: Ensure the exponent is positive before recursion.
    Pow > 0,
    % Calculate the predecessor P1 = Pow - 1.
    P1 is Pow - 1,
    % Recursively find the result of Num^(Pow-1) (Ans1).
    power(Num, P1, Ans1),
    % Calculate the final answer Ans = Num * Ans1.
    Ans is Num * Ans1.
