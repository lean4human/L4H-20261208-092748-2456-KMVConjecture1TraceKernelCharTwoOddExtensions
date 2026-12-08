import Mathlib.RingTheory.Trace.Basic

universe u v

/-- A commutative bilinear multiplication is a perfect evolution product if it has a
natural basis and the linear span of its pair products is the whole space. -/
def KMVCharTwoOddExtension.IsPerfectEvolutionProduct
    {K : Type u} {V : Type v} [Field K] [AddCommGroup V] [Module K V]
    (μ : V →ₗ[K] V →ₗ[K] V) : Prop :=
  ((∀ x y, μ x y = μ y x) ∧
    ∃ (ι : Type) (b : Module.Basis ι K V), ∀ i j, i ≠ j → μ (b i) (b j) = 0) ∧
  Submodule.span K {z | ∃ x y, μ x y = z} = ⊤

/-- The trace-kernel construction for the characteristic-two case of Conjecture 1
in Kaygorodov, Martín González and Viruel, arXiv:2610.22248v1. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type u) (L : Type v) [Field K] [Field L] [Algebra K L] [CharP K 2]
    [FiniteDimensional K L],
    Odd (Module.finrank K L) → 1 < Module.finrank K L →
      let V := (Algebra.trace K L).ker
      Module.finrank K V = Module.finrank K L - 1 ∧ 0 < Module.finrank K V ∧
        ∃ μ : V →ₗ[K] V →ₗ[K] V,
          KMVCharTwoOddExtension.IsPerfectEvolutionProduct μ ∧
            (∀ x : V, (μ x x : L) = (x : L) ^ 2) ∧
            ∀ (a : K) (x : V), μ x x = a • x ↔ x = 0
