/-
Copyright 2026 The Formal Conjectures Authors.
SPDX-License-Identifier: Apache-2.0

The statement comes from google-deepmind/formal-conjectures,
FormalConjectures/ErdosProblems/393.lean. Modified for JSP 324 by
supplying the proof and using the local imports below.

The only new proof step is to discharge Daniel Veljjanoski's abc
hypothesis with OpenAI's theorem. The conditional proof follows
Florian Luca, Proposition 1 (2002). See Luca.lean and README.md.
-/
module

public import JSP324.Luca
import OAI.NumberTheory.ABC.Main

public section

open Filter

namespace Erdos393

/-- Erdős #393 as formalized in Formal Conjectures. This proves divergence only. -/
theorem erdos_393 : Tendsto f atTop atTop :=
  erdos_393.variants.luca OAI.NumberTheory.ABC.abc

end Erdos393

#check Erdos393.erdos_393
#print axioms Erdos393.erdos_393
