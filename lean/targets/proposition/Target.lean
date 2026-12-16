import Mathlib

open Cardinal

universe u

def wishpool_target_prop : Prop :=
  ∃ (V : ℕ → Type u) (G : ∀ n : ℕ, SimpleGraph (V n)),
    (∀ n : ℕ,
      Nonempty ((G n).Coloring ((ℵ_ 1 : Cardinal.{u}).out)) ∧
        ¬ Nonempty ((G n).Coloring ℕ)) ∧
    (∀ i j : ℕ, i ≠ j →
      ¬ ∃ (W : Type u) (H : SimpleGraph W),
        H.chromaticNumber = 4 ∧
          SimpleGraph.IsContained H (G i) ∧ SimpleGraph.IsContained H (G j))
