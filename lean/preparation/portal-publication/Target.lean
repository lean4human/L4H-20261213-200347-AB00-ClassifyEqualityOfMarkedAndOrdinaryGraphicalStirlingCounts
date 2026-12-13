import Mathlib

open scoped Classical

def firstGraphicalStirlingMarks (n r : ℕ) : Finset (Fin n) :=
  Finset.univ.filter fun v => v.val < r

def graphicalStirlingSupported {n : ℕ} (G : SimpleGraph (Fin n))
    (p : Equiv.Perm (Fin n)) : Prop :=
  ∀ v, p v ≠ v → G.Adj v (p v)

noncomputable def graphicalStirlingPermutations {n : ℕ} (G : SimpleGraph (Fin n))
    (k : ℕ) : Finset (Equiv.Perm (Fin n)) :=
  Finset.univ.filter fun p => graphicalStirlingSupported G p ∧ p.partition.parts.card = k

def graphicalStirlingMarksSeparated {n : ℕ} (R : Finset (Fin n))
    (p : Equiv.Perm (Fin n)) : Prop :=
  ∀ x ∈ R, ∀ y ∈ R, p.SameCycle x y → x = y

noncomputable def graphicalStirlingOrdinaryCount {n : ℕ} (G : SimpleGraph (Fin n))
    (k : ℕ) : ℕ :=
  (graphicalStirlingPermutations G k).card

noncomputable def graphicalStirlingMarkedCount {n : ℕ} (G : SimpleGraph (Fin n))
    (R : Finset (Fin n)) (k : ℕ) : ℕ :=
  ((graphicalStirlingPermutations G k).filter (graphicalStirlingMarksSeparated R)).card

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) (r : ℕ), 1 ≤ r → r ≤ n →
    let R := firstGraphicalStirlingMarks n r
    ((∀ k : ℕ, r ≤ k → k ≤ n →
        graphicalStirlingMarkedCount G R k = graphicalStirlingOrdinaryCount G k) ↔
      ¬ ∃ c : Equiv.Perm (Fin n),
        c.IsCycle ∧ graphicalStirlingSupported G c ∧ c.support.card ≤ n - r + 1 ∧
          ∃ x ∈ R, ∃ y ∈ R, x ≠ y ∧ x ∈ c.support ∧ y ∈ c.support)
