% --- Multiplication Implementation (multi) ---

% Predicate: multi(N1, N2, R)
% R is the result of multiplying N1 by N2 (R = N1 * N2).
% This implementation assumes N2 (the multiplier) is a non-negative integer.

% 1. Base Case:
% Any number (N1) multiplied by 0 is 0.
multi(_, 0, 0).

% 2. Recursive Case:
% N1 * N2 = N1 + (N1 * (N2 - 1))
multi(N1, N2, R) :-
    % Guard condition: Ensure the multiplier is positive.
    N2 > 0,
    % Calculate the predecessor P1 = N2 - 1.
    P1 is N2 - 1,
    % Recursively find the result of N1 * (N2 - 1) (R_temp).
    multi(N1, P1, R_temp),
    % Calculate the final result R = N1 + R_temp.
    R is N1 + R_temp.
