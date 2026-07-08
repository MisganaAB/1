namespace Exercises
variable (A B C D I L M P Q R : Prop)

theorem T51 (h1 : P) (h2 : P → Q) : P ∧ Q := by
  apply And.intro
  exact h1
  exact h2 h1

theorem T52 (h1 : P ∧ Q → R) (h2 : Q → P) (h3 : Q) : R := by
  apply h1
  apply And.intro
  exact h2 h3
  exact h3

theorem T53 (h1 : P → Q) (h2 : Q → R) : P → (Q ∧ R) := by
  intro h
  have h3 : Q := h1 h
  apply And.intro
  exact h3
  exact h2 h3


theorem T54 (h1 : P) : Q → P := by
  intro h
  exact h1

theorem T55 (h1 : P → Q) (h2 : ¬Q) : ¬P := by
  intro h
  exact h2 (h1 h)

theorem T56 (h1 : P → (Q → R)) : Q → (P → R) := by
  intro h hp
  exact h1 hp h

theorem T57 (h1 : P ∨ (Q ∧ R)) : P ∨ Q := by
  cases h1 with
  | inl hp =>
    left
    exact hp
  | inr hqr =>
    cases hqr with
    | intro hq hr =>
      right
      exact hq


theorem T58 (h1 : (L ∧ M) → ¬P) (h2 : I → P) (h3 : M) (h4 : I) : ¬L := by
  intro h
  have h5 : P := h2 h4
  have h6 : L ∧ M := ⟨h, h3⟩
  have h7 : ¬P := h1 h6
  exact h7 h5


theorem T59 : P → P := by
  intro h
  exact h

theorem T510 : ¬ (P ∧ ¬P) := by
  intro h
  have hp : P := h.1
  have hnp : ¬ P := h.2
  exact hnp hp

end Exercises
