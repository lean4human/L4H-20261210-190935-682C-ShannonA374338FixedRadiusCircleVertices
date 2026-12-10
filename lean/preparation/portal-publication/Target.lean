import Mathlib

/-- Retain all vertices and add common points of circles with distinct old centers. -/
def shannonA374338Vertices (a b : EuclideanSpace ℝ (Fin 2)) :
    ℕ → Set (EuclideanSpace ℝ (Fin 2))
  | 0 => {a, b}
  | n + 1 =>
      shannonA374338Vertices a b n ∪
        {p | ∃ u ∈ shannonA374338Vertices a b n, ∃ v ∈ shannonA374338Vertices a b n,
          u ≠ v ∧ p ∈ Metric.sphere u (dist a b) ∧ p ∈ Metric.sphere v (dist a b)}

/-- The number of distinct retained vertices at the indicated iteration. -/
noncomputable def shannonA374338VertexCount (a b : EuclideanSpace ℝ (Fin 2))
    (n : ℕ) : ℕ :=
  (shannonA374338Vertices a b n).ncard

/-- The three conjectured formulas from OEIS A374338, covering all positive indices. -/
def wishpool_target_prop : Prop :=
  ∀ (a b : EuclideanSpace ℝ (Fin 2)), a ≠ b →
    (∀ (n k : ℕ), n = 3 * k + 1 →
      shannonA374338VertexCount a b n = (3 * n ^ 2 + 5 * n + 4) / 3) ∧
    (∀ (n k : ℕ), 1 ≤ k → n = 3 * k →
      shannonA374338VertexCount a b n = (3 * n ^ 2 + 5 * n) / 3) ∧
    (∀ (n k : ℕ), 1 ≤ k → n = 3 * k - 1 →
      shannonA374338VertexCount a b n = (3 * n ^ 2 + 5 * n + 2) / 3)
