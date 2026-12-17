import Mathlib

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n → 0 < n →
      ∀ G : SimpleGraph (Fin n),
        let δ : ℝ := (Nat.card ↥G.edgeSet : ℝ) / (n : ℝ) ^ 2
        ∃ H : SimpleGraph (Fin n), H ≤ G ∧
          c * δ ^ 3 * (n : ℝ) ^ 2 ≤ (Nat.card ↥H.edgeSet : ℝ) ∧
          ∀ e ∈ H.edgeSet, ∀ f ∈ H.edgeSet, e ≠ f →
            (∃ v : Fin n, ∃ w : H.Walk v v,
              w.IsCycle ∧ w.length ≤ 6 ∧ e ∈ w.edges ∧ f ∈ w.edges) ∧
            ((∃ x : Fin n, x ∈ e ∧ x ∈ f) →
              ∃ v : Fin n, ∃ w : H.Walk v v,
                w.IsCycle ∧ w.length = 4 ∧ e ∈ w.edges ∧ f ∈ w.edges)
