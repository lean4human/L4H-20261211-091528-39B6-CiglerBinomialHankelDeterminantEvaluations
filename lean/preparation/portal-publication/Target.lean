import Mathlib

def wishpool_target_prop : Prop :=
  let hankel : ℕ → ℤ → ℕ → ℤ := fun r s size =>
    (Matrix.of fun i j : Fin size =>
      let t : ℤ := (i.val : ℤ) + (j.val : ℤ) + s
      if t < 0 then 0 else (Nat.choose (2 * t.toNat + r) t.toNat : ℤ)).det
  ∀ (k : ℕ) (m : ℤ) (n : ℕ), 1 ≤ k → (-1 : ℤ) ≤ m →
    let h : ℕ := ((k : ℤ) + m).toNat
    let offset : ℕ := (m + 1).toNat
    let evenOrder : ℕ := 2 * h
    let oddOrder : ℕ := evenOrder + 1
    let shift : ℤ := -m
    let oddValue : ℤ := (2 * (n : ℤ) + 1) ^ k
    hankel oddOrder shift (oddOrder * n) = oddValue ∧
    hankel oddOrder shift (oddOrder * n + offset) =
      (-1 : ℤ) ^ Nat.choose offset 2 * oddValue ∧
    hankel oddOrder shift (oddOrder * n + h + 1) =
      (-1 : ℤ) ^ Nat.choose (h + 1) 2 * (4 : ℤ) ^ k * ((n : ℤ) + 1) ^ k ∧
    hankel evenOrder shift (evenOrder * n) = (-1 : ℤ) ^ (h * n) ∧
    hankel evenOrder shift (evenOrder * n + offset) =
      (-1 : ℤ) ^ (Nat.choose offset 2 + h * n)
