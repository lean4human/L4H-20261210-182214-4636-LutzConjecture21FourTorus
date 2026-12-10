import Mathlib

open scoped BigOperators

/-- A finite abstract simplicial complex with actual vertex set `Fin n`. -/
def lutzConjecture21FourTorusIsAbstractComplex {n : ℕ} (faces : Finset (Finset (Fin n))) : Prop :=
  (∀ vertex : Fin n, {vertex} ∈ faces) ∧
    (∀ face subface : Finset (Fin n),
      face ∈ faces → subface ⊆ face → subface ∈ faces)

/-- The standard geometric realization in barycentric coordinates with its subtype topology. -/
abbrev LutzConjecture21FourTorusRealization {n : ℕ} (faces : Finset (Finset (Fin n))) : Type :=
  { point : Fin n → ℝ //
    (∀ vertex : Fin n, 0 ≤ point vertex) ∧
      (∑ vertex : Fin n, point vertex) = 1 ∧
      (∃ face ∈ faces, ∀ vertex : Fin n, vertex ∉ face → point vertex = 0) }

/-- The product of four copies of the unit circle in the complex plane. -/
abbrev LutzConjecture21FourTorusSpace : Type :=
  Fin 4 → ↥(Metric.sphere (0 : ℂ) (1 : ℝ))

/-- The four-dimensional case of Lutz's vertex-minimality conjecture. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (faces : Finset (Finset (Fin n))),
    lutzConjecture21FourTorusIsAbstractComplex faces →
    Nonempty (LutzConjecture21FourTorusRealization faces ≃ₜ
      LutzConjecture21FourTorusSpace) →
    31 ≤ n
