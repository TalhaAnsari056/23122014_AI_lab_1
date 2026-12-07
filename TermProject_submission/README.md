# KB Lab - Saim Ayub runs

Talha Ansari

My term project was predicting how many runs Saim Ayub scores in his next T20I innings, using a decision tree in Altair AI Studio. For this lab I wrote the tree's rules as a Prolog knowledge base and ran it on SWISH.

## Files

- `saim_kb.pl` - knowledge base from my regression tree (main file)
- `saim_classifier_kb.pl` - knowledge base from the classification tree
- `data/` - dataset (60 T20I innings, from Cricsheet) and his next innings
- `altair/` - both Altair processes
- `screenshots/` - screenshots from Altair and SWISH

## My tree

Decision Tree in Altair, label = runs, depth 3, min leaf size 10. Split 80/20 with linear sampling: 48 older innings for training and the last 12 for testing.

```
sr_before > 141.45 ?
  yes -> 3.40 runs
  no  -> bat_second_avg_before > 12.955 ?
           yes -> 35.47 runs
           no  -> 16.71 runs
```

I wrote each path as one Prolog rule, e.g. the middle path:

```prolog
predicted_runs(35.47) :- strike_rate(normal), chase_avg(good).
```

My columns are numbers, not words like in the weather example, so first there are 4 small rules that check if the strike rate is above 141.45 and if the chasing average is above 12.955. At the end 3 rules change the runs into low / medium / high (0-14, 15-39, 40+), the same as run_class in my data.

For facts I used his next innings vs New Zealand (sr_before 139.73, bat_second_avg_before 20.11).

## How to run

Paste `saim_kb.pl` into SWISH and run:

```
decision(X).
```

Answer is `X = medium` (35.47 runs). If I change sr_before to 150 it says low.

## Results

My model didn't do well. On the 12 test innings MAE was 18.57 and RMSE 20.45, but just guessing his average every time gives MAE 11.08, so the baseline is better than my tree.

The reason: in all 12 test innings his strike rate was a bit under 141 and his chasing average was over 13, so all of them went to the same leaf and the model said 35 runs every time. He actually averaged about 21 in those games. The "high strike rate -> 3.4 runs" rule doesn't really make sense in cricket either, it came from his early matches and his bad run in 2025. Training MAE was 12.78 vs 18.57 on test, so it's overfitting. 48 innings is just too little.

Accuracy when I turn runs into classes is 41.7%, same as always guessing "Low".

I also tried a classification tree in Altair (label run_class, gain_ratio, depth 3, min leaf 5, runs column removed). After pruning it only had one split: sr_before > 141.45 is Low, otherwise Medium. Accuracy 41.67%, same as baseline, since it said Medium for every test innings. Rules for it are in `saim_classifier_kb.pl`.

## Notes

- `:-` is "if" and `,` is "and".
- Learning finds the pattern, the knowledge base stores it, the query reasons with it (modus ponens).
- The rules don't overlap (`> 141.45` vs `=< 141.45`) so there's only one answer.
- Prolog just follows the rules, so if the tree learned something wrong the knowledge base will say the same wrong thing.
