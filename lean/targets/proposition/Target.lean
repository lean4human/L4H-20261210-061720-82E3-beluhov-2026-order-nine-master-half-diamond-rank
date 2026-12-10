import Mathlib

abbrev BeluhovSomosNineField := FractionRing (MvPolynomial (Fin 4 ⊕ Fin 9) ℚ)

noncomputable def beluhovSomosNineVariable (v : Fin 4 ⊕ Fin 9) : BeluhovSomosNineField :=
  algebraMap (MvPolynomial (Fin 4 ⊕ Fin 9) ℚ) BeluhovSomosNineField (MvPolynomial.X v)

def beluhovIsSomosNineMaster (s : ℤ → BeluhovSomosNineField) : Prop :=
  (∀ k : ℤ, s k ≠ 0) ∧
    (∀ j : Fin 9, s (Int.ofNat j.val) = beluhovSomosNineVariable (Sum.inr j)) ∧
    (∀ k : ℤ, s k * s (k + 9) =
      beluhovSomosNineVariable (Sum.inl 0) * s (k + 1) * s (k + 8) +
      beluhovSomosNineVariable (Sum.inl 1) * s (k + 2) * s (k + 7) +
      beluhovSomosNineVariable (Sum.inl 2) * s (k + 3) * s (k + 6) +
      beluhovSomosNineVariable (Sum.inl 3) * s (k + 4) * s (k + 5))

def beluhovHalfDiamondOffsets {n : ℕ} (d a : Fin n → ℤ) : Prop :=
  Function.Injective d ∧ Function.Injective a ∧
    (∀ i j, d i % 2 = a j % 2) ∧
    ((∀ i j, d i % 4 = d j % 4) ∨ (∀ i j, a i % 4 = a j % 4))

noncomputable def beluhovSomosNineHalfDiamond {n : ℕ}
    (s : ℤ → BeluhovSomosNineField) (d a : Fin n → ℤ) :
    Matrix (Fin n) (Fin n) BeluhovSomosNineField :=
  Matrix.of fun i j => s ((d i + a j) / 2) * s ((a j - d i) / 2)

def wishpool_target_prop : Prop :=
  ∃ s : ℤ → BeluhovSomosNineField, beluhovIsSomosNineMaster s ∧
    ∀ r : ℕ, ∃ d a : Fin (r + 1) → ℤ,
      beluhovHalfDiamondOffsets d a ∧
        Matrix.det (beluhovSomosNineHalfDiamond s d a) ≠ 0
