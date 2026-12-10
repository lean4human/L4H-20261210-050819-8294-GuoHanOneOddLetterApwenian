import Mathlib

/-- The apwenian property for a sequence of natural numbers. -/
def guoHanIsApwenian (a : ℕ → ℕ) : Prop :=
  a 0 = 1 ∧ ∀ n : ℕ, a n % 2 = (a (2 * n + 1) + a (2 * n + 2)) % 2

/-- The period-doubling sequence with first letter 1. -/
def guoHanPeriodDoubling : ℕ → ℕ
  | n => if h : n % 2 = 0 then 1 else 1 - guoHanPeriodDoubling (n / 2)
decreasing_by omega

/-- Guo and Han's Conjecture 2 for all finite alphabets whose only odd letter is 1. -/
def wishpool_target_prop : Prop :=
  ∀ (Sigma : Finset ℕ), 1 ∈ Sigma → (∀ x ∈ Sigma, x % 2 = 1 → x = 1) →
    ∀ (p : ℕ) (σ : ℕ → Fin p → ℕ) (a : ℕ → ℕ), 2 ≤ p →
      (∀ s ∈ Sigma, ∀ r : Fin p, σ s r ∈ Sigma) →
      (∀ n : ℕ, a n ∈ Sigma) →
      (∀ (n : ℕ) (r : Fin p), a (n * p + r) = σ (a n) r) →
      (guoHanIsApwenian a ↔ ∀ n : ℕ, a n % 2 = guoHanPeriodDoubling n)
