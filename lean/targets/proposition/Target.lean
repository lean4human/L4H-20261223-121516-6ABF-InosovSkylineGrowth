import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.SetTheory.Cardinal.Finite

def inosovLine {n : ℕ} (h : Fin n → ℕ) (i j : Fin n) : Prop :=
  i < j ∧ ∀ k : Fin n, i < k → k < j →
    (j.val - i.val) * h k ≤ (j.val - k.val) * h i + (k.val - i.val) * h j

def inosovValid {n : ℕ} (h : Fin n → ℕ) : Prop :=
  ∀ i : Fin n, h i = Nat.card {j : Fin n // inosovLine h i j ∨ inosovLine h j i}

def inosovMinimum (n m : ℕ) : Prop :=
  (∃ h : Fin n → ℕ, inosovValid h ∧ (∑ i, h i) = m) ∧
  ∀ h : Fin n → ℕ, inosovValid h → m ≤ ∑ i, h i

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ a b : ℕ,
    inosovMinimum n a → inosovMinimum (n + 1) b → a + 2 ≤ b
