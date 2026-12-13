import Mathlib

open PowerSeries
open scoped BigOperators

private noncomputable def barryA080100Catalan : PowerSeries ℤ :=
  PowerSeries.catalanSeries.map (Nat.castRingHom ℤ)

private noncomputable def barryA080100G : PowerSeries ℤ :=
  invOfUnit (1 - 4 * X ^ 2) 1

private noncomputable def barryA080100F₂ : PowerSeries ℤ :=
  X * PowerSeries.expand 2 (by decide : (2 : ℕ) ≠ 0) barryA080100Catalan

private noncomputable def barryA080100F₁ : PowerSeries ℤ :=
  X * (1 + barryA080100F₂)

private noncomputable def barryA080100PrintedEntry (n k : ℕ) : ℤ :=
  coeff n (barryA080100G * barryA080100F₁ ^ (k % 2) * (X * barryA080100F₂) ^ (k / 2))

private noncomputable def barryA080100PrintedRow (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.range (n + 1), (barryA080100PrintedEntry n k % 2).toNat

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, barryA080100PrintedRow n = 2 ^ (Nat.digits 2 n).count 0
