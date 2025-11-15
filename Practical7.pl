% --- Fibonacci Sequence Calculation in Prolog ---

% Predicate: generate_FIB(N, T)
% T is the Nth term of the Fibonacci sequence.

% 1. Base Case: The 0th term is 0.
generate_FIB(0, 0).

% 2. Base Case: The 1st term is 1.
generate_FIB(1, 1).

% 3. Recursive Case: The Nth term (T) is the sum of the (N-1)th term (T1) and the (N-2)th term (T2).
generate_FIB(N, T) :-
    % Guard condition: Ensure N is greater than 1 before proceeding.
    N > 1,
    % Calculate the indices for the recursive calls.
    N1 is N - 1,
    N2 is N - 2,
    % Recursively find the (N-1)th term (T1).
    generate_FIB(N1, T1),
    % Recursively find the (N-2)th term (T2).
    generate_FIB(N2, T2),
    % Calculate the final Nth term.
    T is T1 + T2.
