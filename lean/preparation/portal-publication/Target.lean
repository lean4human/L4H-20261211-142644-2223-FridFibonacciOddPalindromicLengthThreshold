import Mathlib

def wishpool_target_prop : Prop :=
  let fibPrefix : ℕ → List Bool := fun n =>
    (Nat.rec (motive := fun _ => List Bool) [false]
      (fun _ word => word.flatMap (fun letter => if letter then [false] else [false, true]))
      n).take n
  let oddLength : ℕ → ℕ := fun k =>
    let digits : List ℕ := (List.replicate (2 * k) [1, 0, 0]).flatten ++ [0, 1, 0]
    (digits.reverse.foldl
      (fun (state : ℕ × ℕ) digit =>
        (state.1 + digit * Nat.fib (state.2 + 2), state.2 + 1))
      (0, 0)).1
  let withinBudget : List Bool → ℕ → Prop := fun word budget =>
    ∃ pieces : List (List Bool),
      pieces.flatten = word ∧ pieces.length ≤ budget ∧
        ∀ piece ∈ pieces, piece ≠ [] ∧ piece.reverse = piece
  ∃ cutoff : ℕ, ∀ k : ℕ, cutoff ≤ k →
    (¬ withinBudget (fibPrefix (oddLength k)) (2 * k + 1)) ∧
      ∀ n : ℕ, n < oddLength k → withinBudget (fibPrefix n) (2 * k + 1)
