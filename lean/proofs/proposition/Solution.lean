-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S1.Words.Antipowers.GargFibonacciPrefixAntipower

open D5.S1.Words.Antipowers

private theorem gargPrefix_eq (n : ℕ) :
    GargPrefixAntipowers.prefix n = GargFibonacciPrefixAntipower.S n := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n ih₀ ih₁ =>
    rw [GargPrefixAntipowers.prefix, GargFibonacciPrefixAntipower.S, ih₀, ih₁]

private theorem gargGet_eq {u v : List (Fin 2)} (h : u = v) (i : ℕ)
    (hu : i < u.length) (hv : i < v.length) :
    u.get ⟨i, hu⟩ = v.get ⟨i, hv⟩ := by
  subst v
  rfl

private theorem gargWord_eq (i : ℕ) :
    GargPrefixAntipowers.word i = GargFibonacciPrefixAntipower.fibW i := by
  unfold GargPrefixAntipowers.word GargFibonacciPrefixAntipower.fibW
  apply gargGet_eq
  exact gargPrefix_eq i

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn heven i j hi hj hij
  simpa only [GargPrefixAntipowers.blockLength, GargFibonacciPrefixAntipower.blockLength,
    gargWord_eq] using (GargFibonacciPrefixAntipower.result n hn heven i j hi hj hij)
