% --- List Concatenation Implementation (conc) ---

% Predicate: conc(L1, L2, L3)
% L3 is the result of appending list L2 to list L1.

% 1. Base Case:
% If the first list (L1) is empty ([]), the result (L3) must be the second list (L2).
conc([], L, L).

% 2. Recursive Case:
% If the first list (L1) is non-empty, we decompose it into Head (H) and Tail (T).
% The resulting list (L3) will start with the same Head (H).
% We then recursively concatenate the Tail (T) with L2 to get the rest of the result (R).
conc([H|T], L2, [H|R]) :-
    % Concatenate the rest of L1 (T) with L2, giving the remainder R.
    conc(T, L2, R).
