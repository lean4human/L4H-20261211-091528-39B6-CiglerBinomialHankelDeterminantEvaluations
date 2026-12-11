import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hc := (h 1 (-1) 0 (by decide) (by decide)).2.2.1
  -- The third identity at these parameters has a one-by-one matrix.
  change (Matrix.of (fun i j : Fin 1 =>
    let t : ℤ := (i.val : ℤ) + (j.val : ℤ) + 1
    if t < 0 then 0 else (Nat.choose (2 * t.toNat + 1) t.toNat : ℤ))).det = 4 at hc
  rw [Matrix.det_fin_one] at hc
  norm_num [Nat.choose] at hc
