% Lab: knowledge base from my classification tree
% Talha Ansari - Saim Ayub T20I
% Classification tree in Altair AI Studio: label = run_class, gain_ratio, depth 3, min leaf 5
% after pruning the tree has only one question: sr_before > 141.45 ?

% ---------- facts ----------
% next innings (New Zealand, Gaddafi Stadium)
opposition(new_zealand).
sr_before(139.73).

% ---------- rules ----------
strike_rate(high) :- sr_before(S), S > 141.45.
strike_rate(normal) :- sr_before(S), S =< 141.45.

% classification tree - one rule for each leaf
score(low) :- strike_rate(high).
score(medium) :- strike_rate(normal).

decision(X) :- score(X).

% queries:
% decision(X).   -> X = medium
% change sr_before(139.73) to sr_before(150) -> X = low
