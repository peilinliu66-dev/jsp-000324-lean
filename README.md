# Erdős 393 · JSP 324

[Peilin Liu](https://github.com/peilinliu66-dev), 13 December 2026. Lean 4 integration with assistance from OpenAI Codex.

[Asymptotic.lean](JSP324/Asymptotic.lean) proves `Erdos393.span_asymptotic`, the limit of f(n)/n is 1 for the minimum positive span of distinct factors of n!. This answers the growth question in [Erdős 393](https://www.erdosproblems.com/393) using the definition in [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/80b5e122847483703fb0590189ef3d101a9f1f76/FormalConjectures/ErdosProblems/393.lean). The finer error bound of the [note](https://github.com/peilinliu66-dev/number-theory-notes/blob/2409db4e768b599d7ddb98489daafa2c778f8679/JSP-000324.md) is outside this Lean result.

The proof by Peilin Liu with OpenAI Codex uses a fixed-size subset of the factors. [Pair](JSP324/Pair.lean) bounds two nearby factors via abc, [Product](JSP324/Product.lean) controls the product of radicals by pairwise gcds, and [Scale](JSP324/Scale.lean) proves the endpoint bound and the binary valuation bound on the span deficit. [Verify393.lean](Verify393.lean) checks the expanded definition and axiom list. The asymptotic proof uses the elementary radical and abc lemmas in Luca.lean, independently of the prior divergence conclusion.

[Main.lean](JSP324/Main.lean) applies Daniel Veljjanoski's [conditional Lean proof](https://github.com/veljjanoski/erdos393-palomar/blob/ec05768609980a27995453bc1701e6fa3004d675/Solution.lean) of Florian Luca's implication to [OpenAI's Lean proof of abc](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean).
For that divergence proof Peilin Liu supplied the integration and port to the pinned environment. See the [full attribution and modifications](JSP324/README.md) and [license](LICENSE). The required OAI sources are included from that revision of openai/math, under the Apache License 2.0. Original notices are retained.

## Reproduce

Use Lean 4.34.1 on Linux or WSL. The toolchain and Mathlib revision are pinned in this repository. Run from a clean checkout.

```bash
export LEAN_NUM_THREADS=5
lake exe cache get $(cat mathlib-imports.txt)
lake build JSP324.Asymptotic
lake env lean Verify393.lean
```

The local `#print axioms` checks of `Erdos393.span_asymptotic` and `Erdos393.erdos_393` both reported only `[propext, Classical.choice, Quot.sound]`.
