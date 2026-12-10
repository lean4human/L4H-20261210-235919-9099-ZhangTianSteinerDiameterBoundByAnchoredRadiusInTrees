import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (T : SimpleGraph V) (k r : ℕ),
    T.IsTree → k ≤ Fintype.card V → 3 ≤ k → r < k → 1 ≤ r →
      let steinerDist (S : Finset V) : ℕ :=
        sInf {m | ∃ H : T.Subgraph, H.Connected ∧ (S : Set V) ⊆ H.verts ∧ H.edgeSet.ncard = m}
      let steinerEcc (v : V) : ℕ :=
        sSup {m | ∃ S : Finset V, v ∈ S ∧ S.card = k ∧ steinerDist S = m}
      let steinerDiam : ℕ :=
        sSup {m | ∃ v : V, steinerEcc v = m}
      let steinerSetEcc (B : Finset V) : ℕ :=
        sSup {m | ∃ S : Finset V, B ⊆ S ∧ S.card = k ∧ steinerDist S = m}
      let steinerRadius : ℕ :=
        sInf {m | ∃ B : Finset V, B.card = r ∧ steinerSetEcc B = m}
      (steinerDiam : ℚ) ≤
        (k : ℚ) / ((k : ℚ) - (r : ℚ)) * (steinerRadius : ℚ) -
          (r : ℚ) * ((r : ℚ) - 1) / ((k : ℚ) - (r : ℚ))
