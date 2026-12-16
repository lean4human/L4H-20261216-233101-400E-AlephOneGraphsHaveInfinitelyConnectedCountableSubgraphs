import Mathlib

universe u

def wishpool_target_prop : Prop :=
  ∀ (V : Type u) (G : SimpleGraph V),
    sInf {c : Cardinal.{u} |
      ∃ C : Type u, Cardinal.mk C = c ∧ Nonempty (G.Coloring C)} = Cardinal.aleph 1 →
    ∃ S : Set V, S.Countable ∧ S.Infinite ∧
      ∀ (x y : S), x ≠ y →
        ∃ paths : ℕ → (G.induce S).Walk x y,
          Function.Injective paths ∧
          (∀ n : ℕ, (paths n).IsPath) ∧
          ∀ i j : ℕ, i ≠ j → ∀ z : S,
            z ∈ (paths i).support → z ∈ (paths j).support → z = x ∨ z = y
