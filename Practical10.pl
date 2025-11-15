% --- List Membership Check (memb) ---

% Predicate: memb(X, L)
% Checks whether element X is a member of list L.

% 1. Base Case:
% X is a member of L if X is the Head (H) of the list L.
memb(X, [X|_]).

% 2. Recursive Case:
% X is a member of L if X is a member of the Tail (T) of the list L.
memb(X, [_|T]) :-
    memb(X, T).
