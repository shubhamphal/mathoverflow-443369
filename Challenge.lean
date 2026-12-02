module

public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.GroupTheory.PGroup
public import Mathlib.RingTheory.AdicCompletion.Basic
public import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
public import Mathlib.RingTheory.Noetherian.Defs
public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import Mathlib.Topology.Algebra.Group.Matrix
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology

@[expose] public section

/-!
# Challenge: MathOverflow 443369 (Just-Infinite Quotients of Linear Pro-`p` Groups)

Pure-Mathlib statement module for independent kernel verification via `comparator`.
-/

namespace Mathoverflow443369

/-- A topological group `G` is a pro-`p` group if it is profinite (compact, Hausdorff, totally
disconnected topological group) and every quotient by an open normal subgroup is a `p`-group. -/
def IsProPGroup (p : ℕ) (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ CompactSpace G ∧ T2Space G ∧ TotallyDisconnectedSpace G ∧
    ∀ (N : Subgroup G) [N.Normal], IsOpen (N : Set G) → IsPGroup p (G ⧸ N)

/-- A topological group `G` is topologically finitely generated if it has a dense finitely
generated subgroup. -/
def IsTopFinitelyGenerated (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  ∃ S : Finset G, Dense (Subgroup.closure (S : Set G) : Set G)

/-- A topological group `H` is just-infinite if it is infinite and every quotient by a nontrivial
closed normal subgroup is finite. -/
def IsJustInfinite (H : Type*) [Group H] [TopologicalSpace H] : Prop :=
  Infinite H ∧ ∀ (N : Subgroup H) [N.Normal], IsClosed (N : Set H) → N ≠ ⊥ → Finite (H ⧸ N)

/-- A topological group `G` is linear over a local ring `R` if there exist `n` and a continuous
injective group homomorphism `G →ₜ* GL_n(R)`, where `R` carries its maximal-ideal adic topology. -/
def IsLinearOver (G : Type*) [Group G] [TopologicalSpace G]
    (R : Type*) [CommRing R] [IsLocalRing R] : Prop :=
  let : TopologicalSpace R := (IsLocalRing.maximalIdeal R).adicTopology
  ∃ (n : ℕ) (f : G →ₜ* Matrix.GeneralLinearGroup (Fin n) R), Function.Injective f

/-- **Disproof of MathOverflow Question 443369 for every prime `p`**: for every prime `p`, there
exist a commutative complete Noetherian local integral domain `R` of characteristic `0`, an
infinite topologically finitely generated pro-`p` group `G` linear over `R`, and a closed normal
subgroup `K` of `G` such that `G ⧸ K` is just-infinite yet admits no injective group homomorphism
(continuous or abstract) into `GL_n(R)` for any `n : ℕ`. -/
theorem counterexample_for_all_primes (p : ℕ) (hp : p.Prime) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G)
      (R : Type) (_ : CommRing R) (_ : IsNoetherianRing R) (_ : IsLocalRing R)
      (_ : IsDomain R) (_ : CharZero R)
      (K : Subgroup G) (_ : K.Normal),
      IsProPGroup p G ∧
      Infinite G ∧
      IsTopFinitelyGenerated G ∧
      IsAdicComplete (IsLocalRing.maximalIdeal R) R ∧
      IsLinearOver G R ∧
      IsClosed (K : Set G) ∧
      IsJustInfinite (G ⧸ K) ∧
      ¬ IsLinearOver (G ⧸ K) R ∧
      ∀ (n : ℕ) (f : (G ⧸ K) →* Matrix.GeneralLinearGroup (Fin n) R), ¬ Function.Injective f := by
  sorry

/-- **Disproof of MathOverflow Question 443369**: a just-infinite continuous quotient of an
infinite topologically finitely generated pro-`p` group linear over a complete Noetherian local
ring `R` need not be linear over `R`. -/
theorem mathoverflow_443369 :
    ¬ (∀ (p : ℕ), p.Prime →
      ∀ (G : Type) [Group G] [TopologicalSpace G],
        IsProPGroup p G →
        Infinite G →
        IsTopFinitelyGenerated G →
        ∀ (R : Type) [CommRing R] [IsNoetherianRing R] [IsLocalRing R],
          IsAdicComplete (IsLocalRing.maximalIdeal R) R →
          IsLinearOver G R →
          ∀ (K : Subgroup G) [K.Normal],
            IsClosed (K : Set G) →
            IsJustInfinite (G ⧸ K) →
            IsLinearOver (G ⧸ K) R) := by
  sorry

end Mathoverflow443369

end
