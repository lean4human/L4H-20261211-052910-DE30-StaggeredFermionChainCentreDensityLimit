import Mathlib

open scoped BigOperators Classical

def wishpool_target_prop : Prop :=
  let allowed (n : ℕ) (a : Fin (3 * n) → Bool) : Prop :=
    ∀ i j : Fin (3 * n), i.val + 1 = j.val → ¬ (a i = true ∧ a j = true)
  let charge (n : ℕ) (y : ℝ) :
      Matrix (Fin (3 * n) → Bool) (Fin (3 * n) → Bool) ℂ :=
    fun a b =>
      ∑ j : Fin (3 * n),
        if allowed n a ∧ allowed n b ∧ a j = false ∧ b j = true ∧
            (∀ k : Fin (3 * n), k ≠ j → a k = b k) then
          ((if j.val % 3 = 2 then (1 : ℝ) else y) : ℂ) *
            (-1 : ℂ) ^ (Finset.univ.filter
              (fun k : Fin (3 * n) => k.val < j.val ∧ b k = true)).card
        else 0
  let hamiltonian (n : ℕ) (y : ℝ) :
      Matrix (Fin (3 * n) → Bool) (Fin (3 * n) → Bool) ℂ :=
    let q := charge n y
    q * q.conjTranspose + q.conjTranspose * q
  let ground (n : ℕ) (y : ℝ) (ψ : (Fin (3 * n) → Bool) → ℂ) : Prop :=
    ψ ≠ 0 ∧
    (∀ a : Fin (3 * n) → Bool, ψ a ≠ 0 →
      allowed n a ∧ (Finset.univ.filter (fun j : Fin (3 * n) => a j = true)).card = n) ∧
    (hamiltonian n y).mulVec ψ = 0
  let centre (n : ℕ) : ℕ :=
    if n % 2 = 0 then (3 * n) / 2 else (3 * (n + 1)) / 2
  let weight (z : ℂ) : ℝ := z.re ^ 2 + z.im ^ 2
  let density (n : ℕ) (ψ : (Fin (3 * n) → Bool) → ℂ) : ℝ :=
    (∑ a : Fin (3 * n) → Bool,
      if ∃ j : Fin (3 * n), j.val + 1 = centre n ∧ a j = true then weight (ψ a) else 0) /
    (∑ a : Fin (3 * n) → Bool, weight (ψ a))
  let predictedDensity (y : ℝ) : ℝ :=
    let t := |y|
    if t ≤ 1 then
      2 * t ^ 2 / (1 + 2 * t ^ 2 + Real.sqrt (1 + 8 * t ^ 2))
    else
      (4 * t ^ 2 - 1 - 4 * t * Real.sqrt (t ^ 2 - 1)) / (1 + 8 * t ^ 2)
  ∀ y : ℝ,
    (∀ m : ℕ, ∃ ψ : (Fin (3 * (m + 1)) → Bool) → ℂ, ground (m + 1) y ψ) ∧
    (∀ ψ : (m : ℕ) → (Fin (3 * (m + 1)) → Bool) → ℂ,
      (∀ m : ℕ, ground (m + 1) y (ψ m)) →
        Filter.Tendsto (fun m : ℕ => density (m + 1) (ψ m)) Filter.atTop
          (nhds (predictedDensity y)))
