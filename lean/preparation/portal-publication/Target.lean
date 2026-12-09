import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar

open Matrix Finset

/-- A generating matrix `(I | Bᵀ)` of a B-form code: `B` is antisymmetric with zero diagonal. -/
abbrev AngelinosBForm.IsBForm {p c : ℕ} (B : Matrix (Fin c) (Fin c) (ZMod p)) : Prop :=
  Bᵀ = -B ∧ ∀ i, B i i = 0

/-- The full enumerator of the code `{(r, Bᵀ r)}` at `x_{ab} = t_a t_b`. -/
def AngelinosBForm.enumerator {p c : ℕ} [NeZero p] (t : ZMod p → ℂ) (B : Matrix (Fin c) (Fin c) (ZMod p)) :
    ℂ :=
  ∑ r : Fin c → ZMod p, ∏ i, t (r i) * t ((Bᵀ *ᵥ r) i)

/-- The averaged enumerator conjecture, arXiv:2206.14825v1, Eq. (5.5). -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (c : ℕ) (t : ZMod p → ℂ), (∀ a, t (-a) = t a) →
    (∑ B ∈ (univ : Finset (Matrix (Fin c) (Fin c) (ZMod p))).filter AngelinosBForm.IsBForm, AngelinosBForm.enumerator t B) /
        (p : ℂ) ^ (c * (c - 1) / 2) =
      t 0 ^ (2 * c) + ((∑ k : ZMod p, (∑ a : ZMod p, ∑ b : ZMod p,
        (Real.cos (2 * Real.pi * k.val * a.val * b.val / p) : ℂ) * t a * t b) ^ c) -
        p * t 0 ^ c * (∑ a, t a) ^ c) / (p : ℂ) ^ c
