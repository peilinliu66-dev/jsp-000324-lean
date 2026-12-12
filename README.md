# The span of distinct factors of a factorial · Erdős 393 · JSP 324

[Peilin Liu](https://github.com/peilinliu66-dev), 13 December 2026. Lean implementation with OpenAI Codex.

The current target is [JSP324.Direct.Span](JSP324/Direct/Span.lean). It uses the minimum $f(n)$ from [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/80b5e122847483703fb0590189ef3d101a9f1f76/FormalConjectures/ErdosProblems/393.lean). The span is taken over **distinct** positive integers with product $n!$. Both endpoints must be present.

* `Erdos393.logarithmic_deficit` proves $n-f(n)\le 8\lfloor\log_2 n\rfloor+8$ for every sufficiently large $n$.
* `Erdos393.unbounded_deficit` proves that the deficit is unbounded, with witnesses $n=k!-1$.
* `Erdos393.span_asymptotic` gives $f(n)/n\to 1$. Theorems `erdos_393`, `finite_level` and `finite_one` give divergence, finiteness at each fixed span and in particular a negative answer for infinitely many occurrences of span one.

The [mathematical note](https://github.com/peilinliu66-dev/number-theory-notes/blob/2409db4e768b599d7ddb98489daafa2c778f8679/JSP-000324.md) gives a finer leading constant and secondary term in the deficit, and an additional estimate at exponential endpoints. These remain outside the Lean statements above.

## Proof

[Pair](JSP324/Direct/Pair.lean) applies [OpenAI's abc theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean) to two nearby positive integers after division by their gcd. [Product](JSP324/Direct/Product.lean) bounds the product of radicals by using pairwise gcds. [Scale](JSP324/Direct/Scale.lean) applies this to a fixed number of factors. For each fixed positive $k$, eventually $b^k\le 2^{10n}$, where $b$ is the largest factor and the span $D$ is less than $n$.

[Count](JSP324/Direct/Count.lean) uses the interval of length $D+1$ ending at $b$. The product of the omitted terms divides $\binom{b}{D+1}$. Hence at most $\lfloor\log_2 b\rfloor$ even terms are missing. The binary valuation also bounds $n-D-1$. Taking $k=200$ in the scale bound forces at least $n/3$ factors. Their product is $n!\le n^n$, so the smallest factor is at most $n^3$ and $b\le n^4$. Substitution yields the claimed logarithmic error without a prime sieve.

## Scope and provenance

The current proof uses Mathlib and OpenAI's abc theorem directly. The necessary OAI sources from the linked revision retain their original notices under the [Apache License 2.0](LICENSE). The problem definition and the divergence statement are adapted from Formal Conjectures.

The [previous version](https://github.com/peilinliu66-dev/jsp-000324-lean/tree/ff24b6218ad4d443883b23cf91c2676ff91a7d2a) used Daniel Veljjanoski's formalization of Florian Luca's conditional proof for divergence, as well as elementary lemmas from that port for the first-order asymptotic. Its files and [attribution](JSP324/README.md) are retained for the historical version. The direct proof carries forward the author's fixed-size argument with new elementary deductions. It does not import the earlier port. Build the two versions separately since each defines the same problem.

## Reproduce

In the repository root on Linux or WSL with Lean 4.34.1, run

```bash
export LEAN_NUM_THREADS=5
lake exe cache get $(cat mathlib-imports.txt)
lake build JSP324.Direct.Span
lake env lean VerifyDirect393.lean
```

[VerifyDirect393.lean](VerifyDirect393.lean) checks the expanded statements. All six local axiom checks reported only `[propext, Classical.choice, Quot.sound]`.

