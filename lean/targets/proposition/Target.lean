import Mathlib

open scoped BigOperators Matrix ComplexOrder ComplexConjugate

/-- Alice and Bob each hold four qubits, grouped in the order (1, 2), (3, 4). -/
abbrev FourCopyConcentrationBound.Q := (Fin 2 × Fin 2) × (Fin 2 × Fin 2)

abbrev FourCopyConcentrationBound.QubitMatrix := Matrix (Fin 2) (Fin 2) ℂ

def FourCopyConcentrationBound.normalized
    (C : FourCopyConcentrationBound.QubitMatrix) : Prop :=
  (∑ i : Fin 2, ∑ j : Fin 2, ‖C i j‖ ^ 2) = 1

noncomputable def FourCopyConcentrationBound.amp4
    (C : FourCopyConcentrationBound.QubitMatrix) (a b : FourCopyConcentrationBound.Q) : ℂ :=
  C a.1.1 b.1.1 * C a.1.2 b.1.2 * C a.2.1 b.2.1 * C a.2.2 b.2.2

/-- The output coefficients of the joint success branch. -/
noncomputable def FourCopyConcentrationBound.output
    (KA KB : Matrix (Fin 2) FourCopyConcentrationBound.Q ℂ)
    (C : FourCopyConcentrationBound.QubitMatrix) : FourCopyConcentrationBound.QubitMatrix :=
  fun i j => ∑ a : FourCopyConcentrationBound.Q, ∑ b : FourCopyConcentrationBound.Q,
    KA i a * KB j b * FourCopyConcentrationBound.amp4 C a b

/-- Every normalized input yields a multiple of the fixed Bell vector, possibly zero. -/
def FourCopyConcentrationBound.universal
    (KA KB : Matrix (Fin 2) FourCopyConcentrationBound.Q ℂ) : Prop :=
  ∀ C : FourCopyConcentrationBound.QubitMatrix, FourCopyConcentrationBound.normalized C →
    FourCopyConcentrationBound.output KA KB C 0 1 = 0 ∧
      FourCopyConcentrationBound.output KA KB C 1 0 = 0 ∧
      FourCopyConcentrationBound.output KA KB C 0 0 =
        FourCopyConcentrationBound.output KA KB C 1 1

noncomputable def FourCopyConcentrationBound.success
    (KA KB : Matrix (Fin 2) FourCopyConcentrationBound.Q ℂ)
    (C : FourCopyConcentrationBound.QubitMatrix) : ℝ :=
  ∑ i : Fin 2, ∑ j : Fin 2, ‖FourCopyConcentrationBound.output KA KB C i j‖ ^ 2

/-- The right-hand side of Eq. (8) in arXiv:2509.09423v2. -/
noncomputable def FourCopyConcentrationBound.B
    (C : FourCopyConcentrationBound.QubitMatrix) : ℝ :=
  2 * ‖C 0 1 ^ 4 * C 1 0 ^ 4‖ + 2 * ‖C 0 0 ^ 4 * C 1 1 ^ 4‖ -
    4 * (C 0 0 ^ 2 * C 1 1 ^ 2 * (conj (C 0 1)) ^ 2 * (conj (C 1 0)) ^ 2).re

/-- The conjectured bound for direct protocols with one product success branch. -/
def wishpool_target_prop : Prop :=
  ∀ KA KB : Matrix (Fin 2) FourCopyConcentrationBound.Q ℂ,
    (1 - KAᴴ * KA).PosSemidef → (1 - KBᴴ * KB).PosSemidef →
      FourCopyConcentrationBound.universal KA KB →
        ∀ C, FourCopyConcentrationBound.normalized C →
          FourCopyConcentrationBound.success KA KB C ≤ FourCopyConcentrationBound.B C
