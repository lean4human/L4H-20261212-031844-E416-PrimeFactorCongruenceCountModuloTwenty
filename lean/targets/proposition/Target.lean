import Mathlib

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, (61 : ℝ) ≤ x →
    let qualifying := (Finset.Icc (1 : ℕ) ⌊x⌋₊).filter fun (k : ℕ) =>
      (20 : ℤ) ∣ (k : ℤ) - (ArithmeticFunction.cardFactors k : ℤ)
    x / 20 < (qualifying.card : ℝ)
