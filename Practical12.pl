% --- List Length Parity Check ---

% =================================================================
% 1. PREDICATE: even_length(List)
% True if List contains an even number of elements.
% =================================================================

% Base Case 1: The empty list has a length of 0, which is even.
even_length([]).

% Recursive Case:
% If we remove two elements (Head1, Head2), the remaining Tail must also have an even length.
even_length([_, _ | Tail]) :-
    even_length(Tail).


% =================================================================
% 2. PREDICATE: odd_length(List)
% True if List contains an odd number of elements.
% =================================================================

% Base Case 1: A list containing exactly one element has a length of 1, which is odd.
odd_length([_]).

% Recursive Case:
% If we remove two elements (Head1, Head2), the remaining Tail must also have an odd length.
odd_length([_, _ | Tail]) :-
    odd_length(Tail).
