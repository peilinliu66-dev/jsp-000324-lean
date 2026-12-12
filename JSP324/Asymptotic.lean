import JSP324.Scale

noncomputable section

open Filter Finset ABC Erdos393Proof
open scoped Nat

namespace Erdos393

/-- The minimum is attained and has span at most n-1. -/
private lemma witness {n : ℕ} (hn : 2 ≤ n) :
    0 < f n ∧ f n + 1 ≤ n ∧ ∃ a : ℕ, 0 < a ∧
      ∃ S ⊆ Icc a (a+f n), a ∈ S ∧ a+f n ∈ S ∧ ∏ i ∈ S, i = n ! := by
  let U := {m : ℕ | 1 ≤ m ∧ ∃ a : ℕ, ∃ s ⊆ Icc a (a + m), a ∈ s ∧ a + m ∈ s ∧
    ∏ i ∈ s, i = n !}
  have hm : n-1 ∈ U := by
    refine ⟨by omega, 1, Ico 1 (n+1), ?_, ?_, ?_, prod_Ico_id_eq_factorial n⟩
    · intro i hi
      obtain ⟨h1,h2⟩ := mem_Ico.mp hi
      exact mem_Icc.mpr ⟨h1, by omega⟩
    · exact mem_Ico.mpr ⟨le_rfl, by omega⟩
    · exact mem_Ico.mpr ⟨by omega, by omega⟩
  have hle : f n ≤ n-1 := Nat.sInf_le hm
  obtain ⟨hD, a, S, hs, ha, hb, hp⟩ : f n ∈ U := Nat.sInf_mem ⟨_,hm⟩
  have had : a ∣ n ! := hp ▸ dvd_prod_of_mem (fun i => i) ha
  exact ⟨hD, by omega, a, Nat.pos_of_dvd_of_pos had (Nat.factorial_pos n), S, hs, ha, hb, hp⟩

/-- The first-order asymptotic for the minimum span in Erdős problem 393. -/
theorem span_asymptotic :
    Tendsto (fun n : ℕ => (f n : ℝ) / (n : ℝ)) atTop (nhds 1) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨k, hk⟩ := exists_nat_gt (24 / ε)
  have hk' : 0 < k := by exact_mod_cast (show (0:ℝ) < k from (by positivity : (0:ℝ) < 24/ε).trans hk)
  have hkε : 24 < (k : ℝ)*ε := (div_lt_iff₀ hε).mp hk
  filter_upwards [fixed_scale k hk', eventually_ge_atTop 2, eventually_ge_atTop k] with n hs hn hkn
  obtain ⟨hD, hDn, a, ha, S, hS, hsa, hsb, hp⟩ := witness hn
  have h₁ := deficit ha hDn hS hp
  have h₂ := hs a (f n) ha hD hDn S hS hsa hsb hp
  let j := (n-(f n+1))/2
  have h₃ : j*k ≤ 10*n := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
    rw [pow_mul]
    exact (Nat.pow_le_pow_left h₁ k).trans h₂
  have h₄ : (n - f n) * k ≤ 22 * n := by
    have h₅ : n - f n ≤ 2*j + 2 := by unfold j; omega
    have h₆ := Nat.mul_le_mul_right k h₅
    rw [Nat.add_mul, mul_assoc] at h₆
    omega
  have hn' : 0 < n := by omega
  have hnR : 0 < (n:ℝ) := by positivity
  have h₇ : ((n:ℝ) - f n) * k ≤ 22 * n := by
    rw [← Nat.cast_sub (by omega : f n ≤ n)]
    exact_mod_cast h₄
  have hle : (f n : ℝ) / n ≤ 1 :=
    (div_le_one hnR).mpr (by exact_mod_cast (show f n ≤ n by omega))
  rw [Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr hle), neg_sub, sub_lt_comm, lt_div_iff₀ hnR]
  apply lt_of_mul_lt_mul_right _ (by positivity : (0:ℝ) ≤ k)
  linarith only [h₇, mul_lt_mul_of_pos_right hkε hnR, hnR]

end Erdos393

