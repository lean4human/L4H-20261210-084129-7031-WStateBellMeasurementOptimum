import Mathlib

open scoped BigOperators ComplexConjugate Matrix

noncomputable def wStateBsmPauli : Fin 3 → Matrix (Fin 2) (Fin 2) ℂ
  | 0 => !![0, 1; 1, 0]
  | 1 => !![0, -Complex.I; Complex.I, 0]
  | 2 => !![1, 0; 0, -1]

/-- The W-state correlation vector from equation (10). -/
noncomputable def wStateBsmTau (e f : Fin 3 → EuclideanSpace ℝ (Fin 3)) (μ ν : Fin 4) :
    Fin 3 → ℝ := fun k =>
  let w : ((Fin 2 × Fin 2) × Fin 2) → ℂ := fun i =>
    if i = ((0, 0), 1) ∨ i = ((0, 1), 0) ∨ i = ((1, 0), 0) then
      1 / Complex.sqrt 3 else 0
  (Matrix.trace (Matrix.vecMulVec w (star w) *
      Matrix.kronecker (Matrix.kronecker (if μ = 0 then 1 else
          ∑ j : Fin 3,
            ((e (if _h : μ = 0 then 0 else ⟨μ.val - 1, by omega⟩) j : ℝ) : ℂ) •
              wStateBsmPauli j)
        (wStateBsmPauli k)) (if ν = 0 then 1 else
          ∑ j : Fin 3,
            ((f (if _h : ν = 0 then 0 else ⟨ν.val - 1, by omega⟩) j : ℝ) : ℂ) •
              wStateBsmPauli j))).re

/-- The squared projections onto two orthogonal unit directions in equation (11). -/
noncomputable def wStateBsmLambda (u v : Fin 3 → ℝ) : ℝ :=
  sSup {q : ℝ | ∃ n n' : Fin 3 → ℝ,
    (∑ i : Fin 3, (n i)^2) = 1 ∧ (∑ i : Fin 3, (n' i)^2) = 1 ∧
    (∑ i : Fin 3, n i * n' i) = 0 ∧
    q = (∑ i : Fin 3, u i * n i)^2 + (∑ i : Fin 3, v i * n' i)^2}

/-- The sharp value of the variational expression in Proposition 1 for the pure W state. -/
def wishpool_target_prop : Prop :=
  Real.sqrt (sSup {q : ℝ |
    ∃ e f : Fin 3 → EuclideanSpace ℝ (Fin 3),
      Orthonormal ℝ e ∧ Orthonormal ℝ f ∧
      ∃ μ ν μ' ν' : Fin 4,
        q = wStateBsmLambda (wStateBsmTau e f μ ν) (wStateBsmTau e f μ' ν')}) =
    Real.sqrt 13 / 3
