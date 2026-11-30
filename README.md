# pl2anntruth

Boolean formula to truth table (the layer before pl2ann)

Compiles a Boolean formula into its truth table, which is the target pl2ann would train a network on. Variables are sorted and assignments are listed in binary order.

Based on: RENN / pl2ann (Prolog to ANN), mnns

## Usage

```prolog
?- consult('pl2anntruth.pl').

?- run(a, Out).
Out = [0,1].

?- run(not(a), Out).
Out = [1,0].

?- run(and(a,b), Out).
Out = [0,0,0,1].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `pl2anntruth.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
