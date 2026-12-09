import Mathlib

/-- The finite Fibonacci prefixes from the substitution 0 ↦ 01, 1 ↦ 0. -/
def GargPrefixAntipowers.prefix : ℕ → List (Fin 2)
  | 0 => [0]
  | 1 => [0, 1]
  | n + 2 => GargPrefixAntipowers.prefix (n + 1) ++ GargPrefixAntipowers.prefix n

private theorem gargPrefixLength (i : ℕ) : i < (GargPrefixAntipowers.prefix i).length := by
  induction i using Nat.twoStepInduction with
  | zero => decide
  | one => decide
  | more n ih₀ ih₁ =>
    rw [GargPrefixAntipowers.prefix, List.length_append]
    omega

/-- The letter at zero-based index i, read from the i-th finite prefix. -/
def GargPrefixAntipowers.word (i : ℕ) : Fin 2 :=
  (GargPrefixAntipowers.prefix i).get ⟨i, gargPrefixLength i⟩

def GargPrefixAntipowers.blockLength (n : ℕ) : ℕ :=
  Nat.fib n / 2 + Nat.fib (n - 1)

/-- Garg, Conjecture 18. The first F_n - 1 blocks of the specified length are distinct. -/
def wishpool_target_prop : Prop :=
  ∀ n ≥ 1, Even (Nat.fib n) → ∀ i j : ℕ,
    i < Nat.fib n - 1 → j < Nat.fib n - 1 → i ≠ j →
    (fun t : Fin (GargPrefixAntipowers.blockLength n) =>
      GargPrefixAntipowers.word (i * GargPrefixAntipowers.blockLength n + t.val)) ≠
    (fun t : Fin (GargPrefixAntipowers.blockLength n) =>
      GargPrefixAntipowers.word (j * GargPrefixAntipowers.blockLength n + t.val))
