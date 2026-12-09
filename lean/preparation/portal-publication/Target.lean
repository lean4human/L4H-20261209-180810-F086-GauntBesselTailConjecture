import Mathlib

open Real Set MeasureTheory

/-- The modified Bessel function of the second kind on positive arguments. -/
noncomputable def gauntBesselK (r z : ℝ) : ℝ :=
  ∫ u in Ioi 0, exp (-z * cosh u) * cosh (r * u)

noncomputable def gauntBesselAlpha (ν n : ℝ) : ℝ :=
  ν + n - sqrt ((ν + n) ^ 2 - 2 * ν - 1)

noncomputable def gauntBesselAlphaPrime (ν n : ℝ) : ℝ :=
  ν + n + sqrt ((ν + n) ^ 2 - 2 * ν - 1)

noncomputable def gauntBesselTail (ν p x : ℝ) : ℝ :=
  ∫ t in Ioi x, t ^ (-ν) * gauntBesselK p t

/-- Gaunt, Conjecture 2.4, including sharpness and the identity at n = 1. -/
def wishpool_target_prop : Prop :=
  (∀ n ν : ℝ, n < 1 → 1 - n + sqrt (2 * (1 - n)) ≤ ν → ∀ x : ℝ, 0 < x →
    x ^ (-ν) * gauntBesselK (ν + n - gauntBesselAlpha ν n) x <
      gauntBesselTail ν (ν + n) x) ∧
  (∀ n ν : ℝ, n < 1 → 1 - n + sqrt (2 * (1 - n)) ≤ ν → ∀ β : ℝ,
    β ∉ ({gauntBesselAlpha ν n, gauntBesselAlphaPrime ν n} : Set ℝ) →
    (∀ x : ℝ, 0 < x → x ^ (-ν) * gauntBesselK (ν + n - β) x <
      x ^ (-ν) * gauntBesselK (ν + n - gauntBesselAlpha ν n) x) ∨
    (∃ y : ℝ, 0 < y ∧ gauntBesselTail ν (ν + n) y <
      y ^ (-ν) * gauntBesselK (ν + n - β) y)) ∧
  (∀ ν x : ℝ, 0 < x → gauntBesselTail ν (ν + 1) x = x ^ (-ν) * gauntBesselK ν x)
