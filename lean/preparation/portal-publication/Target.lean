import Mathlib

open Filter
open scoped BigOperators

/-- The members of a subfamily of size k have one common pairwise LCM. -/
def e856HasEqualLcmTuple (k : ℕ) (A : Finset ℕ) : Prop :=
  ∃ S : Finset ℕ, S ⊆ A ∧ S.card = k ∧
    ∃ L : ℕ, ∀ a ∈ S, ∀ b ∈ S, a ≠ b → Nat.lcm a b = L

/-- Maximum reciprocal sum of a subset of the positive integers through N
  with no k distinct members sharing their pairwise LCM. -/
noncomputable def e856MaxReciprocalSum (k N : ℕ) : ℝ :=
  sSup {s : ℝ | ∃ A : Finset ℕ, A ⊆ Finset.Icc 1 N ∧ ¬ e856HasEqualLcmTuple k A ∧
    s = ∑ a ∈ A, (a : ℝ)⁻¹}

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k →
    ∃ C : ℝ, 0 < C ∧
      ∀ᶠ N : ℕ in atTop,
        e856MaxReciprocalSum k N ≤ C * (Real.log N / Real.log (Real.log N))
