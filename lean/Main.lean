import ResearchRestrictedConclusion

open Filter

namespace PiPower

theorem base_exponent (b : ℕ) (hb : 2 ≤ b) :
    PiNormality.RestrictedExponent.exponent b Real.pi = 1 :=
  PiNormality.RestrictedComparison.pi_power_denominator_exponent b hb

theorem power_bound (b : ℕ) (hb : 2 ≤ b) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ p : ℤ,
      ((b ^ n : ℕ) : ℝ) ^ (-(1 + ε)) < |Real.pi - (p : ℝ) / (b ^ n : ℕ)| :=
  PiNormality.RestrictedComparison.pi_power_denominator_lower_bound b hb (1 + ε) (by linarith)

theorem smooth_bound (S : Finset ℕ) (hS : ∀ r ∈ S, 2 ≤ r) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ q : ℕ in atTop, (∃ e : ℕ → ℕ, q = ∏ r ∈ S, r ^ e r) →
      ∀ p : ℤ, (q : ℝ) ^ (-(1 + ε)) < |Real.pi - (p : ℝ) / q| :=
  PiNormality.SmoothDenominators.generated_lower_bound
    PiNormality.RestrictedComparison.pi_power_denominator_lower_bound hS (by linarith)

theorem prime_support_bound (S : Finset ℕ) (hS : ∀ r ∈ S, Nat.Prime r)
    (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ q : ℕ in atTop, q.primeFactors ⊆ S → ∀ p : ℤ,
      (q : ℝ) ^ (-(1 + ε)) < |Real.pi - (p : ℝ) / q| := by
  filter_upwards [smooth_bound S (fun r hr => (hS r hr).two_le) ε hε,
    eventually_gt_atTop (0 : ℕ)] with q hq hpos
  intro hsub
  apply hq
  refine ⟨q.factorization, (Nat.prod_primeFactors_pow_factorization hpos.ne').trans ?_⟩
  apply Finset.prod_subset hsub
  intro r _ hn
  have hz : q.factorization r = 0 := by
    by_contra hf
    exact hn (by simpa [Nat.support_factorization] using (Finsupp.mem_support_iff.mpr hf))
  simp [hz]

/-- In particular this applies to the convergents, whose errors are less
than the inverse square of their denominators. -/
theorem large_prime_of_good_approximation (B : ℕ) :
    ∀ᶠ q : ℕ in atTop, ∀ p : ℤ,
      |Real.pi - (p : ℝ) / q| ≤ (q : ℝ) ^ (-(2 : ℝ)) →
      ∃ r ∈ q.primeFactors, B < r := by
  let S := (Finset.range (B + 1)).filter Nat.Prime
  have hS : ∀ r ∈ S, Nat.Prime r := fun _ hr => (Finset.mem_filter.mp hr).2
  filter_upwards [prime_support_bound S hS 1 (by norm_num)] with q hq
  intro p hp
  by_contra! hx
  have hs : q.primeFactors ⊆ S := by
    intro r hr
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hx r hr)),
      Nat.prime_of_mem_primeFactors hr⟩
  have hh := hq hs p
  exact (not_lt_of_ge hp) (by simpa only [show (1 : ℝ) + 1 = 2 by norm_num] using hh)

end PiPower
