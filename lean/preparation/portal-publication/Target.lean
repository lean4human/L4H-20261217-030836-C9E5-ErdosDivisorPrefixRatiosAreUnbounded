import Mathlib

open Filter
open scoped BigOperators

/-- The least positive integer whose nonempty positive-divisor prefix sums to n,
with value zero if none exists. The zero-padded formula from Formal Conjectures
gives the same minimum. Beyond the divisor count, terms add zero. The empty
divisor finset at modulus zero only yields n = 0, where the value is zero. -/
noncomputable def erdos1054LeastModulus (n : ℕ) : ℕ :=
  open scoped Classical in
  if h : ∃ m : ℕ, ∃ k : ℕ, 1 ≤ k ∧
      n = ∑ i ∈ Finset.Iio k, Nat.nth (fun d => d ∈ m.divisors) i then
    Nat.find h
  else 0

def wishpool_target_prop : Prop :=
  (atTop : Filter ℕ).limsup (fun n : ℕ => (erdos1054LeastModulus n : EReal) / n) = ⊤
