% --- Maximum of Two Numbers in Prolog ---

% Predicate: max(X, Y, M)
% M is the maximum of the two numbers X and Y.

% 1. Rule 1: M is X if X is greater than or equal to Y.
max(X, Y, X) :-
    X >= Y.

% 2. Rule 2: M is Y if Y is strictly greater than X.
% NOTE: We must use a strict inequality (>) here to prevent the two rules
% from firing simultaneously when X = Y (Prolog's cuts are often used
% to prevent this, but two distinct rules work perfectly well here too).
max(X, Y, Y) :-
    Y > X.
