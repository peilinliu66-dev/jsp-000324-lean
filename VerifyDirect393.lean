import JSP324.Direct.Span

open Filter
open scoped Nat

example : Tendsto (fun n : ℕ =>
    (↑(sInf {m : ℕ | 1 ≤ m ∧ ∃ a : ℕ, ∃ s ⊆ Finset.Icc a (a+m), a ∈ s ∧ a+m ∈ s ∧
        ∏ i ∈ s, i = n !}) : ℝ) / (n : ℝ)) atTop (nhds 1) :=
  Erdos393.span_asymptotic

example : ∀ᶠ n : ℕ in atTop,
    n - sInf {m : ℕ | 1 ≤ m ∧ ∃ a : ℕ, ∃ s ⊆ Finset.Icc a (a+m), a ∈ s ∧ a+m ∈ s ∧
        ∏ i ∈ s, i = n !} ≤ 8 * Nat.log 2 n + 8 :=
  Erdos393.logarithmic_deficit

example : ¬ {n : ℕ | Erdos393.f n = 1}.Infinite := by
  exact fun h => h Erdos393.finite_one

#print axioms Erdos393.logarithmic_deficit
#print axioms Erdos393.unbounded_deficit
#print axioms Erdos393.span_asymptotic
#print axioms Erdos393.erdos_393
#print axioms Erdos393.finite_level
#print axioms Erdos393.finite_one

