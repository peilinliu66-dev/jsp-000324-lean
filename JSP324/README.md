# JSP 324 · Erdős problem 393

This page documents Main.lean and Luca.lean. For the new proof of f(n) ∼ n, see [Asymptotic.lean](Asymptotic.lean) and the [top-level build guide](../README.md).

The original Lean 4 proof establishes the divergence statement in
[Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/80b5e122847483703fb0590189ef3d101a9f1f76/FormalConjectures/ErdosProblems/393.lean).

```lean
theorem Erdos393.erdos_393 : Tendsto Erdos393.f atTop atTop
```

For each natural number M, all sufficiently large n have f(n) ≥ M. Here f(n)
is the minimum positive span of a finite set of distinct natural numbers with
product n!, with both interval endpoints required to belong to the set.
The definition uses the same infimum as Formal Conjectures, including the
value 0 for n ≤ 1. The growth rate in the [original question](https://www.erdosproblems.com/393)
is established in Asymptotic.lean.

## Contribution and attribution

The contribution to Main.lean is removing the abc hypothesis. In
[Main.lean](Main.lean), the complete proof term is

```lean
erdos_393.variants.luca OAI.NumberTheory.ABC.abc
```

Both definitions of the radical reduce to `n.primeFactors.prod id`.
The two finite-exception statements are definitionally equal. The final theorem
has no hypotheses.

- **Florian Luca** supplied the mathematical argument in Proposition 1 of
  [*The Diophantine equation P(x) = n! and a result of M. Overholt*](https://web.math.pmf.unizg.hr/glasnik/37.2/37(2)-04.pdf),
  Glas. Mat. Ser. III 37 (2002), 269–273.
- **Daniel Veljjanoski** formalized the conditional result for this problem.
  [Luca.lean](Luca.lean) adapts his [Solution.lean](https://github.com/veljjanoski/erdos393-palomar/blob/ec05768609980a27995453bc1701e6fa3004d675/Solution.lean)
  ([Palomar](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-02-000011),
  [authorship and license](https://github.com/veljjanoski/erdos393-palomar/blob/ec05768609980a27995453bc1701e6fa3004d675/formalization.yaml)).
  Changes for Lean 4.34.1 consist of a source notice, individual Mathlib imports
  and renaming an unused binder from `hε` to `_hε`. The proof body is unchanged.
- **The Formal Conjectures Authors** supplied
  [the definition of f and theorem statements](https://github.com/google-deepmind/formal-conjectures/blob/a64e959c32c270df4dd0d96d2027481f15750534/FormalConjectures/ErdosProblems/393.lean)
  and [ABC.radical](https://github.com/google-deepmind/formal-conjectures/blob/a64e959c32c270df4dd0d96d2027481f15750534/FormalConjectures/Wikipedia/ABC.lean).
  The statements are reproduced locally without importing the conjecture files.
- **OpenAI** supplied the unconditional [abc theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean).
  It is imported as a dependency.

The sources here use the [Apache License 2.0](LICENSE). No priority claim is made.

## Reproduce

Use Lean `v4.34.1`, Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612` and
the `OAI.NumberTheory.ABC.Main` module from
[openai/math](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean)
at `0a7d702ba75db81ba09de7600adeefcd637588c1`.

Place this directory as `JSP324/` directly inside the prepared project root
alongside `OAI/` and `.lake/`. From that root run

```bash
bash JSP324/check.sh
```

The script uses the sibling `lean-4.34.1-linux/bin` toolchain when present,
otherwise the toolchain on PATH. It reads the project's Lean search path,
compiles the two local modules into `JSP324/.build/`, and checks the final
axiom report. It never requests a dependency build.

For a fresh independent setup, use the pinned OpenAI repository's
`lean/` directory as the project root. Prepare its dependencies and build
only the target `lake build OAI.NumberTheory.ABC.Main` before running the
command above. The local run used an existing shared Lake project with
the indicated Mathlib revision and prebuilt ABC module.

## Lean output

```text
Erdos393.erdos_393 : Tendsto Erdos393.f atTop atTop
'Erdos393.erdos_393' depends on axioms: [propext, Classical.choice, Quot.sound]
```
