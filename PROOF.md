# Proof: pl2anntruth

## Specification

`run(F, T)`: let V be the sorted list of F's variables. T lists F's value for every assignment of 0/1 to V, in binary counting order with the first variable as the most significant bit.

## Proof

**Termination.** `vars/2` and `evalf/3` recurse on subterms. `assign/2` recurses on a shorter list, and member over a two-element list has finitely many choices, so findall finishes.

**Correctness.** `assign/2` lists the assignments in lexicographic order with 0 before 1, which is binary counting order. `evalf/3` follows the Boolean semantics clause by clause, by structural induction on F. findall collects one value per assignment in that order.

**Determinism.** The answer comes from findall, so there is exactly one. The negation and double-negation lemmas check the semantics on all pairs.

## Lemmas (machine-checked on all 200 pairs)

- `size_is_power_of_two`
- `negation_complements`
- `double_negation`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
