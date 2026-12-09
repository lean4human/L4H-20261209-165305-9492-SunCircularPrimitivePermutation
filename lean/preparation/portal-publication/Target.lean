import Mathlib

/-- Sun's Conjecture 3.8 on circular permutations with primitive shifted products. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [Fintype F] [DecidableEq F],
    7 < Fintype.card F → ∀ a₀ : F,
      ∃ e : Fin (Fintype.card F - 1) ≃ {x : F // x ≠ 0},
        ∀ i, IsPrimitiveRoot
          (a₀ + (e i : F) * (e (finRotate _ i) : F)) (Fintype.card F - 1)
