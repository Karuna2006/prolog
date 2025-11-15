% --- List Insertion (insert) ---

% Predicate: insert(Item, Position, InputList, ResultList)
% Inserts Item (I) into InputList (L) at 1-based Position (N), yielding ResultList (R).

% 1. Base Case: Position N is 1.
% When the position counter reaches 1, prepend the item (I) to the rest of the list (L)
% to form the result (R).
insert(I, 1, L, [I|L]).

% 2. Recursive Case: Position N > 1.
% We take the current Head (H) of the list and place it into the result list R.
% We then decrement the position (N) and continue the recursion on the Tail (T).
insert(I, N, [H|T], [H|R]) :-
    % Guard condition to ensure N is positive and greater than 1.
    N > 1,
    % Decrement the position counter for the recursive call.
    N1 is N - 1,
    % Recursively insert the item I at the new position N1 into the Tail T,
    % resulting in the remainder of the list R.
    insert(I, N1, T, R).
