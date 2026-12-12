# Erdős 393 · JSP 324

[Peilin Liu](https://github.com/peilinliu66-dev), 13 December 2026. Lean 4 integration with assistance from OpenAI Codex.

This repository proves `Erdos393.erdos_393 : Tendsto Erdos393.f atTop atTop`.
This is the divergence question in [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/80b5e122847483703fb0590189ef3d101a9f1f76/FormalConjectures/ErdosProblems/393.lean).
The quantitative asymptotics in the [mathematical note](https://github.com/peilinliu66-dev/number-theory-notes/blob/2409db4e768b599d7ddb98489daafa2c778f8679/JSP-000324.md) are outside the Lean result.

[Main.lean](JSP324/Main.lean) applies Daniel Veljjanoski's [conditional Lean proof](https://github.com/veljjanoski/erdos393-palomar/blob/ec05768609980a27995453bc1701e6fa3004d675/Solution.lean) of Florian Luca's implication to [OpenAI's Lean proof of abc](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean).
Peilin Liu's contribution is the integration and port to the pinned environment. See the [full attribution and modifications](JSP324/README.md) and [license](LICENSE). The required OAI sources are included from that revision of openai/math, under the Apache License 2.0. Original notices are retained.

## Reproduce

Use Lean 4.34.1 on Linux or WSL. The toolchain and Mathlib revision are pinned in this repository. Run from a clean checkout.

```bash
export LEAN_NUM_THREADS=5
lake exe cache get $(cat mathlib-imports.txt)
lake build OAI.NumberTheory.ABC.Main
bash JSP324/check.sh
```

The last command compiles the two proof modules and checks that `#print axioms Erdos393.erdos_393` reports only `[propext, Classical.choice, Quot.sound]`.
