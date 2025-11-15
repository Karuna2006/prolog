% --- List Reversal Implementation (reverse) ---

% The main predicate for reversing a list.
% It calls a helper predicate (rev_acc) which uses an accumulator.
% reverse(List, ReversedList)
reverse(L, R) :-
    % Start the accumulation process.
    % The accumulator (A) begins as an empty list ([]).
    rev_acc(L, [], R).


% --- Helper Predicate (rev_acc) ---

% rev_acc(InputList, Accumulator, FinalResult)

% 1. Base Case:
% When the InputList is empty ([]), the FinalResult (R) is the current state of the Accumulator (A).
% The accumulator now holds all elements of the original list in reverse order.
rev_acc([], R, R).

% 2. Recursive Case:
% Decompose the InputList into Head (H) and Tail (T).
rev_acc([H|T], Acc, R) :-
    % Prepend the current Head (H) to the Accumulator (Acc).
    % This new list ([H|Acc]) becomes the NewAccumulator (NewAcc) for the next step.
    % Continue the recursion with the Tail (T) and the NewAccumulator.
    rev_acc(T, [H|Acc], R).
