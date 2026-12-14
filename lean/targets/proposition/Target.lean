import Mathlib.Algebra.Order.BigOperators.Group.List
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Paths
import Mathlib.Data.List.Chain
import Mathlib.Data.Nat.Choose.Basic

/-- Weak monotonicity in either direction uses degrees in the entire graph. -/
def CaroTuzaDegreeMonotone.pathBound {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (r : ℕ) : Prop :=
  ∀ (u v : Fin n) (p : G.Walk u v), p.IsPath →
    ((p.support.IsChain fun a b => G.degree a ≤ G.degree b) ∨
      (p.support.IsChain fun a b => G.degree b ≤ G.degree a)) →
    p.support.length ≤ r

/-- Edge counts of graphs meeting the path bound and the specified condition. -/
def CaroTuzaDegreeMonotone.graphEdgeCounts (n r : ℕ)
    (condition : SimpleGraph (Fin n) → Prop) : Set ℕ :=
  {m | ∃ (G : SimpleGraph (Fin n)) (d : DecidableRel G.Adj),
    letI := d
    condition G ∧ CaroTuzaDegreeMonotone.pathBound G r ∧ G.edgeFinset.card = m}

/-- Each partition is represented by its increasing list of positive part sizes. -/
def CaroTuzaDegreeMonotone.validParts (n r : ℕ) (sizes : List ℕ) : Prop :=
  sizes.length = r ∧ sizes.sum = n ∧ sizes.Pairwise (· < ·) ∧
    ∀ a ∈ sizes, 1 ≤ a

/-- Count all vertex pairs except pairs within a part. -/
def CaroTuzaDegreeMonotone.totalMinusWithin (n : ℕ) (sizes : List ℕ) : ℕ :=
  n.choose 2 - (sizes.map (fun a => a.choose 2)).sum

/-- The benchmark is the largest score realized by admissible part sizes. -/
def CaroTuzaDegreeMonotone.distinctPartEdgeCounts (n r : ℕ)
    (score : List ℕ → ℕ) : Set ℕ :=
  {m | ∃ sizes, CaroTuzaDegreeMonotone.validParts n r sizes ∧ score sizes = m}

/-- Caro–Tuza, Section 6(1), equality for every order in the stated range. -/
def wishpool_target_prop : Prop :=
  ∀ r n : ℕ, 2 ≤ r → (r + 1).choose 2 ≤ n → ∃ m,
    IsGreatest (CaroTuzaDegreeMonotone.graphEdgeCounts n r (fun _ => True)) m ∧
    IsGreatest (CaroTuzaDegreeMonotone.distinctPartEdgeCounts n r
      (CaroTuzaDegreeMonotone.totalMinusWithin n)) m
