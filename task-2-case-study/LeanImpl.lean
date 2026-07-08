def safeDivide (a b : Nat) (h : b ≠ 0) : Nat :=
  let _ := h
  a / b


theorem denominator_not_zero
    (_ b : Nat)
    (h : b ≠ 0) :
    b ≠ 0 := by
  exact h


theorem divide_by_one (a : Nat) :
    safeDivide a 1 (by decide) = a := by
  simp [safeDivide]
