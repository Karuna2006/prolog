% --- Factorial Calculation in Prolog ---

% Predicate: factorial(N, F)
% F is the factorial of the non-negative integer N.

% 1. Base Case: The factorial of 0 is 1.
factorial(0, 1).

% 2. Recursive Case:
% The factorial of N (F) is N multiplied by the factorial of (N-1) (F1).
factorial(N, F) :-
    % Ensure N is a positive integer before proceeding.
    N > 0,
    % Calculate the predecessor N1 = N - 1.
    N1 is N - 1,
    % Recursively find the factorial of N1.
    factorial(N1, F1),
    % Calculate the final result F = N * F1.
    F is N * F1.
