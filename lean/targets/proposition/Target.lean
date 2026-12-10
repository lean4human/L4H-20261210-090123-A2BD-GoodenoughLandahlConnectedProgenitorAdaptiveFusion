import Mathlib

/-- A Pauli letter up to phase, given by its X and Z bits. -/
abbrev ConnectedProgenitorFusion.Pauli := Bool × Bool

def ConnectedProgenitorFusion.pauliI : ConnectedProgenitorFusion.Pauli := (false, false)

/-- The letter at `w` in the product of canonical graph-state generators indexed by `U`. -/
def ConnectedProgenitorFusion.genProduct {V : Type} [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V) (w : V) :
    ConnectedProgenitorFusion.Pauli :=
  (decide (w ∈ U), decide (Odd (U.filter (G.Adj w)).card))

/-- A graph-state stabilizer with a nonidentity letter at `e` restricts to a
nontrivial logical operator on the physical vertices. -/
def ConnectedProgenitorFusion.IsNontrivialLogical {V : Type} [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (e : V)
    (P : V → ConnectedProgenitorFusion.Pauli) : Prop :=
  ∃ U : Finset V, (∀ w, w ≠ e → P w = ConnectedProgenitorFusion.genProduct G U w) ∧
    ConnectedProgenitorFusion.genProduct G U e ≠ ConnectedProgenitorFusion.pauliI

/-- The rank fixes the order of physical fusions. The axis at a physical vertex
depends only on success or failure at earlier physical vertices. -/
structure ConnectedProgenitorFusion.AdaptiveStrategy {V : Type} (e : V) where
  rank : V → ℤ
  rank_inj : ∀ a b, a ≠ e → b ≠ e → rank a = rank b → a = b
  axis : V → (V → Bool) → ConnectedProgenitorFusion.Pauli
  axis_ne : ∀ w o, axis w o ≠ ConnectedProgenitorFusion.pauliI
  causal : ∀ w (o o' : V → Bool), (∀ u, u ≠ e → rank u < rank w → o u = o' u) →
    axis w o = axis w o'

/-- Logical failure occurs when a nontrivial logical operator is a substring
of the failure axes realized on the failed physical vertices. -/
def ConnectedProgenitorFusion.LogicalFailure {V : Type} [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (e : V)
    (S : ConnectedProgenitorFusion.AdaptiveStrategy e) (o : V → Bool) : Prop :=
  ∃ P : V → ConnectedProgenitorFusion.Pauli,
    ConnectedProgenitorFusion.IsNontrivialLogical G e P ∧
      ∀ w, w ≠ e →
        (o w = false → P w = ConnectedProgenitorFusion.pauliI ∨ P w = S.axis w o) ∧
        (o w = true → P w = ConnectedProgenitorFusion.pauliI)

def ConnectedProgenitorFusion.HasPerfectAdaptiveStrategy {V : Type} [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (e : V) : Prop :=
  ∃ S : ConnectedProgenitorFusion.AdaptiveStrategy e, ∀ o : V → Bool,
    (∃ w, w ≠ e ∧ o w = true) → ¬ ConnectedProgenitorFusion.LogicalFailure G e S o

/-- Finite connected progenitor graphs with a valid encoding vertex support perfect adaptive fusion. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (e : V),
    G.Connected → (∃ w, G.Adj e w) → ConnectedProgenitorFusion.HasPerfectAdaptiveStrategy G e
