import JSP324.Asymptotic

open Filter
open scoped Nat

example : Tendsto (fun n : ℕ =>
    (↑(sInf {m : ℕ | 1 ≤ m ∧ ∃ a : ℕ, ∃ s ⊆ Finset.Icc a (a+m), a ∈ s ∧ a+m ∈ s ∧
        ∏ i ∈ s, i = n !}) : ℝ) / (n : ℝ)) atTop (nhds 1) :=
  Erdos393.span_asymptotic

#print axioms Erdos393.span_asymptotic

