/-
  Bekenstein–Hawking Holographic Entropy Bound
  Formalized in Lean 4 without `sorry` and without external axioms.
-/

namespace BekensteinHawking

/--
  Holographic entropy bound in integer-scaled form:
  `4 * lP2 * S ≤ kB * A`, where `lP2 = ℓ_P^2 > 0`, `kB > 0`,
  `A` is the horizon area, and `S` is the entropy.
-/
def HolographicBound (lP2 kB A S : Nat) : Prop :=
  4 * lP2 * S ≤ kB * A

/--
  Superadditivity under black hole merger (Hawking Area Theorem):
  If two horizons with areas `A₁, A₂` and entropies `S₁, S₂` satisfy the
  Bekenstein–Hawking bound, and the merged horizon has area `A_final ≥ A₁ + A₂`,
  then the combined entropy `S₁ + S₂` also satisfies the bound for `A_final`.
-/
theorem merger_entropy_bound
    (lP2 kB A₁ A₂ A_final S₁ S₂ : Nat)
    (h₁ : HolographicBound lP2 kB A₁ S₁)
    (h₂ : HolographicBound lP2 kB A₂ S₂)
    (h_area : A_final ≥ A₁ + A₂) :
    HolographicBound lP2 kB A_final (S₁ + S₂) := by
  unfold HolographicBound at *
  calc 4 * lP2 * (S₁ + S₂)
      = 4 * lP2 * S₁ + 4 * lP2 * S₂ := Nat.mul_add (4 * lP2) S₁ S₂
    _ ≤ kB * A₁ + kB * A₂ := Nat.add_le_add h₁ h₂
    _ = kB * (A₁ + A₂) := (Nat.mul_add kB A₁ A₂).symm
    _ ≤ kB * A_final := Nat.mul_le_mul_left kB h_area

end BekensteinHawking
