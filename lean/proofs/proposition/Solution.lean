-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Geometry.ShannonFixedRadiusCircleVertices

open D5.S3.Geometry.ShannonFixedRadiusCircleVertices

private theorem shannonA374338Vertices_eq (a b : EuclideanSpace ℝ (Fin 2)) (n : ℕ) :
    shannonA374338Vertices a b n = ShannonA374338.vertices a b n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [shannonA374338Vertices, ShannonA374338.vertices, ih]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  have h := ShannonA374338.result
  unfold ShannonA374338.claim at h
  simpa only [shannonA374338VertexCount, ShannonA374338.vertexCount,
    shannonA374338Vertices_eq] using h
