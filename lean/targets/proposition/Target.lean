import Mathlib.Computability.MyhillNerode

/-- The words whose square is a scattered subsequence of a given word. -/
def GuyotSquareRootStateComplexity.squareRootLanguage {A : Type} (w : List A) : Language A :=
  {x | List.Sublist (x ++ x) w}

/-- The universal upper bound in Guyot's Conjecture 2.10. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n →
    ∀ (A : Type) [Finite A] (w : List A), w.length ≤ n →
      let c := (n + 2) / 3
      ∃ m : ℕ, m ≤ c ^ 2 - c + 3 ∧
        ∃ M : DFA A (Fin m), M.accepts = GuyotSquareRootStateComplexity.squareRootLanguage w
