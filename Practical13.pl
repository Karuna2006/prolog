% --- Maximum Element of a List (maxlist) ---

% Predicate: maxlist(L, M)
% M is the maximum numerical element in the list L.

% 1. Base Case:
% If the list contains only one element, that element is the maximum.
maxlist([M], M).

% 2. Recursive Case (Head is the Maximum):
% If the Head (H) is greater than or equal to the maximum of the Tail (M_tail),
% then H is the overall maximum (M).
maxlist([H|T], H) :-
    % Find the maximum of the rest of the list.
    maxlist(T, M_tail),
    % Check if the current Head is the greater number.
    H >= M_tail.

% 3. Recursive Case (Tail Max is the Maximum):
% If the maximum of the Tail (M_tail) is greater than the Head (H),
% then M_tail is the overall maximum (M).
maxlist([H|T], M_tail) :-
    % Find the maximum of the rest of the list.
    maxlist(T, M_tail),
    % Check if the Tail Max is the greater number.
    M_tail > H.
