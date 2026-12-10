import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder Kronecker

private abbrev SmolinQubits := Fin 2 × Fin 2 × Fin 2 × Fin 2

private def smolinPauliX : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]

private def smolinPauliZ : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]

private noncomputable def smolinPauli : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ :=
  ![1, smolinPauliX, Complex.I • (smolinPauliX * smolinPauliZ), smolinPauliZ]

private noncomputable def smolinTensorFourth (j : Fin 4) : Matrix SmolinQubits SmolinQubits ℂ :=
  smolinPauli j ⊗ₖ (smolinPauli j ⊗ₖ (smolinPauli j ⊗ₖ smolinPauli j))

private noncomputable def smolinCorrelations : Matrix SmolinQubits SmolinQubits ℂ :=
  smolinTensorFourth 1 + smolinTensorFourth 2 + smolinTensorFourth 3

private noncomputable def smolinState : Matrix SmolinQubits SmolinQubits ℂ :=
  (1 / 16 : ℂ) • (1 + smolinCorrelations)

private noncomputable def noisySmolin (p : ℝ) : Matrix SmolinQubits SmolinQubits ℂ :=
  p • smolinState + (1 - p) • ((1 / 16 : ℂ) • 1)

private def smolinIsDensity {ι : Type*} [Fintype ι] (ρ : Matrix ι ι ℂ) : Prop :=
  ρ.PosSemidef ∧ Matrix.trace ρ = 1

private def smolinIsBipartiteSeparable {A B : Type*} [Fintype A] [Fintype B]
    (ρ : Matrix (A × B) (A × B) ℂ) : Prop :=
  ∃ (n : ℕ) (p : Fin n → ℝ) (σ : Fin n → Matrix A A ℂ) (τ : Fin n → Matrix B B ℂ),
    (∀ t, 0 ≤ p t) ∧
      (∑ t, p t = 1) ∧
      (∀ t, smolinIsDensity (σ t) ∧ smolinIsDensity (τ t)) ∧
      ρ = ∑ t, (p t : ℂ) • (σ t ⊗ₖ τ t)

private def smolinSepOneOneTwo : Set (Matrix SmolinQubits SmolinQubits ℂ) :=
  convexHull ℝ {ρ | ∃ (a b : Matrix (Fin 2) (Fin 2) ℂ)
    (c : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ),
    smolinIsDensity a ∧ smolinIsDensity b ∧ smolinIsDensity c ∧ ρ = a ⊗ₖ (b ⊗ₖ c)}

private def smolinSepFull : Set (Matrix SmolinQubits SmolinQubits ℂ) :=
  convexHull ℝ {ρ | ∃ (a b c d : Matrix (Fin 2) (Fin 2) ℂ),
    smolinIsDensity a ∧ smolinIsDensity b ∧ smolinIsDensity c ∧ smolinIsDensity d ∧
      ρ = a ⊗ₖ (b ⊗ₖ (c ⊗ₖ d))}

private def smolinSepTwoTwo : Set (Matrix SmolinQubits SmolinQubits ℂ) :=
  {ρ | smolinIsBipartiteSeparable (ρ.submatrix (Equiv.prodAssoc (Fin 2) (Fin 2) (Fin 2 × Fin 2))
    (Equiv.prodAssoc (Fin 2) (Fin 2) (Fin 2 × Fin 2)))}

private noncomputable def smolinHsDist (X Y : Matrix SmolinQubits SmolinQubits ℂ) : ℝ :=
  Real.sqrt (Matrix.trace ((X - Y)ᴴ * (X - Y))).re

private noncomputable def smolinDistanceValue (p : ℝ) : ℝ :=
  if p ≤ 1 / 3 then 0 else Real.sqrt 3 / 4 * (p - 1 / 3)

def wishpool_target_prop : Prop := ∀ p ∈ Set.Icc (0 : ℝ) 1,
  IsLeast {d | ∃ σ, smolinIsBipartiteSeparable σ ∧ d = smolinHsDist (noisySmolin p) σ}
    (smolinDistanceValue p) ∧
  IsLeast {d | ∃ σ ∈ smolinSepOneOneTwo, d = smolinHsDist (noisySmolin p) σ}
    (smolinDistanceValue p) ∧
  IsLeast {d | ∃ σ ∈ smolinSepFull, d = smolinHsDist (noisySmolin p) σ}
    (smolinDistanceValue p) ∧
  IsLeast {d | ∃ σ ∈ smolinSepTwoTwo, d = smolinHsDist (noisySmolin p) σ} 0
