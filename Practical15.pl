% --- List Element Deletion (delete) ---

% Predicate: delete(Position, InputList, ResultList)
% Removes the element at the 1-based Position (N) from InputList (L),
% generating ResultList (R).

% 1. Base Case: Position N is 1.
% When the position counter reaches 1, the element at the Head is the one to be removed.
% We skip the Head ([_|T]) and unify the result (R) with the Tail (T).
delete(1, [_|T], T).

% 2. Recursive Case: Position N > 1.
% We take the current Head (H) of the Input List (L) and place it into the Result List (R).
% We then decrement the position (N) and continue the recursion on the Tail (T).
delete(N, [H|T], [H|R]) :-
    % Guard condition to ensure N is positive and greater than 1.
    N > 1,
    % Decrement the position counter for the recursive call.
    N1 is N - 1,
    % Recursively delete the element at the new position N1 from the Tail T,
    % resulting in the remainder of the list R.
    delete(N1, T, R).
