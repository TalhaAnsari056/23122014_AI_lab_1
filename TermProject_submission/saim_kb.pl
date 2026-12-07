% Lab: Populate a knowledge base using logic
% Talha Ansari
% Saim Ayub - runs in his next T20I innings
% Rules are taken from my decision tree in Altair AI Studio (depth 3, min leaf size 10)

% ---------- facts ----------
% his next innings (New Zealand, Gaddafi Stadium)
% change these values to test another innings
opposition(new_zealand).
home_away(home).
sr_before(139.73).
bat_second_avg_before(20.11).

% ---------- rules ----------
% my data has numbers, so first check which side of the split it falls
strike_rate(high) :- sr_before(S), S > 141.45.
strike_rate(normal) :- sr_before(S), S =< 141.45.

chase_avg(good) :- bat_second_avg_before(A), A > 12.955.
chase_avg(poor) :- bat_second_avg_before(A), A =< 12.955.

% decision tree - one rule for each leaf
predicted_runs(3.40) :- strike_rate(high).
predicted_runs(35.47) :- strike_rate(normal), chase_avg(good).
predicted_runs(16.71) :- strike_rate(normal), chase_avg(poor).

% runs to class, same as run_class in my dataset (low 0-14, medium 15-39, high 40+)
score(low) :- predicted_runs(R), R < 15.
score(medium) :- predicted_runs(R), R >= 15, R < 40.
score(high) :- predicted_runs(R), R >= 40.

% final answer
decision(X) :- score(X).

% queries:
% decision(X).        -> X = medium
% predicted_runs(R).  -> R = 35.47
