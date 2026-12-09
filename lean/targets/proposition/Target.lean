import Mathlib.Data.Fintype.Perm
import Mathlib.SetTheory.Cardinal.Finite

/-- An internal position whose two neighbours have smaller values. -/
private def LiangSaganQ86b.IsPeak {n : ℕ} (π : Equiv.Perm (Fin n)) (j : Fin n) : Prop :=
  ∃ l r : Fin n, l.val + 1 = j.val ∧ j.val + 1 = r.val ∧ π l < π j ∧ π r < π j

/-- The pinnacle values in increasing order of position. -/
noncomputable def LiangSaganQ86b.pinnacleWord {n : ℕ} (π : Equiv.Perm (Fin n)) :
    List (Fin n) := by
  classical
  exact ((List.finRange n).filter fun j => decide (LiangSaganQ86b.IsPeak π j)).map π

/-- The number of permutations with ordered pinnacle word `σ` in one-based labels. -/
noncomputable def LiangSaganQ86b.pin (n : ℕ) (σ : List ℕ) : ℕ :=
  Nat.card {π : Equiv.Perm (Fin n) // (LiangSaganQ86b.pinnacleWord π).map
    (fun v => v.val + 1) = σ}

/-- Question 8.6(b) for the sequence starting at size one, including the empty word. -/
def wishpool_target_prop : Prop :=
  ∀ σ : List ℕ, σ.Nodup → (∀ a ∈ σ, 0 < a) →
    ∀ m : ℕ, 2 ≤ m →
      LiangSaganQ86b.pin (m - 1) σ * LiangSaganQ86b.pin (m + 1) σ ≤
        LiangSaganQ86b.pin m σ ^ 2
