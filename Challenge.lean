module

public import Std

/-!
# Sharp size thresholds for mixed-failure parity certificates

The finite undirected multigraph has vertex type V, edge identity type E,
and two endpoint maps. A single spanning subgraph must preserve the
existence of vertex-simple paths of each parity for every surviving pair
under all failures of at most f vertices and edge identities in total.

Both thresholds are uniform over all inputs of order r. The first bounds
the multiplicity of each nonloop pair by μ. The second imposes no cap.
-/

@[expose] public section
namespace ParityLayerBound

def volume (r d : Nat) := d*r - d*(d+1)/2

/-- The maximum of g over 2 through D, with empty maximum zero. -/
def peak (g : Nat → Nat) : Nat → Nat
  | 0 => 0
  | D+1 => if 2 ≤ D+1 then max (peak g D) (g (D+1)) else 0

def optimum (r K : Nat) (w : Nat → Nat) :=
  peak (fun d => w d * volume r d) (min K r)

def totalWeight (f μ d : Nat) := min μ (f+3-d)

end ParityLayerBound

namespace ParitySharp
open ParityLayerBound

def value (r f μ : Nat) : Nat := optimum r (f+2) (totalWeight f μ)

end ParitySharp

namespace ParityRaw
open ParityLayerBound

variable {V E : Type}

def Order (V : Type) (r : Nat) : Prop :=
  ∃ vs : List V, vs.Nodup ∧ (∀ v, v ∈ vs) ∧ vs.length = r

def FiniteEdges (E : Type) : Prop :=
  ∃ es : List E, es.Nodup ∧ ∀ e, e ∈ es

def Joins (src dst : E → V) (e : E) (u v : V) : Prop :=
  (src e = u ∧ dst e = v) ∨ (src e = v ∧ dst e = u)

/-- Multiplicity is counted only at pairs of distinct vertices.
Parallel identities in either orientation share one bound. -/
def Cap (src dst : E → V) (μ : Nat) : Prop :=
  ∀ u v, u ≠ v → ∃ ds : List E, ds.Nodup ∧
    (∀ e, e ∈ ds ↔ Joins src dst e u v) ∧ ds.length ≤ μ

/-- Both lists are in traversal order. Every step names a surviving
identity. The simplicity requirement is applied below to the whole walk. -/
inductive Walk (src dst : E → V) (S : E → Prop) (X : List V) (F : List E)
    (s : V) : V → List V → List E → Prop where
  | start (ok : s ∉ X) : Walk src dst S X F s s [s] []
  | extend {u v : V} {ys : List V} {ds : List E} {e : E}
      (prev : Walk src dst S X F s u ys ds)
      (left : u ∉ X) (right : v ∉ X) (kept : S e) (live : e ∉ F)
      (ends : Joins src dst e u v) :
      Walk src dst S X F s v (ys ++ [v]) (ds ++ [e])

def Answer (src dst : E → V) (S : E → Prop) (X : List V) (F : List E)
    (s t : V) (p : Nat) : Prop :=
  ∃ (vs : List V) (ds : List E), Walk src dst S X F s t vs ds ∧
    vs.Nodup ∧ ds.Nodup ∧ ds.length % 2 = p

/-- X and F range independently over original vertex and edge lists,
including failed identities that are not retained in out. -/
def Good (src dst : E → V) (f : Nat) (out : List E) : Prop :=
  ∀ (X : List V) (F : List E), X.Nodup → F.Nodup → X.length + F.length ≤ f →
    ∀ s t, s ∉ X → t ∉ X → ∀ p, p < 2 →
      (Answer src dst (fun _ => True) X F s t p ↔
        Answer src dst (fun e => e ∈ out) X F s t p)

def Fits (src dst : E → V) (f k : Nat) : Prop :=
  ∃ out : List E, out.Nodup ∧ Good src dst f out ∧ out.length ≤ k

/-- A budget k works for every input with the stated cap exactly when
it reaches the capped maximum. The cap may be zero. -/
theorem uniform_iff (r f μ k : Nat) :
    (∀ (V E : Type) (src dst : E → V), Order V r → FiniteEdges E →
      Cap src dst μ → Fits src dst f k) ↔ ParitySharp.value r f μ ≤ k := by sorry

/-- The sharp budget over all finite inputs of order r. -/
theorem uncapped_iff (r f k : Nat) :
    (∀ (V E : Type) (src dst : E → V), Order V r → FiniteEdges E →
      Fits src dst f k) ↔ optimum r (f+2) (fun i => f+3-i) ≤ k := by sorry

end ParityRaw
end
