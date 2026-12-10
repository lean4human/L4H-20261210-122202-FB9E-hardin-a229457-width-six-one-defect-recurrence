import Mathlib

/-- Horizontal bonds within one row. -/
def hardinA229457Horizontal : Finset (Fin 6 × Fin 6) :=
  Finset.univ.image fun j : Fin 5 => (j.castSucc, j.succ)

/-- Vertical bonds between two consecutive rows. -/
def hardinA229457Vertical : Finset (Fin 6 × Fin 6) :=
  Finset.univ.image fun j : Fin 6 => (j, j)

/-- Count the bonds with equal colours at their two cells. -/
def hardinA229457BondDefects (bonds : Finset (Fin 6 × Fin 6))
    (r s : Fin 6 → Fin 3) : ℕ :=
  (bonds.filter fun e => r e.1 = s e.2).card

/-- Count all new defects when rows are appended to an existing row. -/
def hardinA229457TailDefects : (Fin 6 → Fin 3) → List (Fin 6 → Fin 3) → ℕ
  | _, [] => 0
  | r, s :: rows =>
      hardinA229457BondDefects hardinA229457Vertical r s +
        hardinA229457BondDefects hardinA229457Horizontal s s +
        hardinA229457TailDefects s rows

def hardinA229457Defects : List (Fin 6 → Fin 3) → ℕ
  | [] => 0
  | r :: rows =>
      hardinA229457BondDefects hardinA229457Horizontal r r +
        hardinA229457TailDefects r rows

/-- Every smaller colour must occur before a cell in row-major order. -/
def hardinA229457Canonical {n : ℕ} (f : Fin n × Fin 6 → Fin 3) : Prop :=
  letI : LT (Fin n × Fin 6) :=
    (LinearOrder.lift' finProdFinEquiv finProdFinEquiv.injective).toLT
  ∀ i b, b < f i → ∃ j, j < i ∧ f j = b

noncomputable def hardinA229457Count (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter fun f : Fin n × Fin 6 → Fin 3 =>
    hardinA229457Defects (List.ofFn fun i j => f (i, j)) = 1 ∧
      hardinA229457Canonical f).card

/-- Hardin's recurrence from index 16 onward, with integer arithmetic. -/
def wishpool_target_prop : Prop :=
  ∀ t : ℕ,
    (hardinA229457Count (t + 16) : ℤ) =
      60 * hardinA229457Count (t + 15) - 1482 * hardinA229457Count (t + 14) +
      20016 * hardinA229457Count (t + 13) - 167163 * hardinA229457Count (t + 12) +
      924894 * hardinA229457Count (t + 11) - 3537110 * hardinA229457Count (t + 10) +
      9593166 * hardinA229457Count (t + 9) - 18693789 * hardinA229457Count (t + 8) +
      26218062 * hardinA229457Count (t + 7) - 26188161 * hardinA229457Count (t + 6) +
      18139608 * hardinA229457Count (t + 5) - 8262712 * hardinA229457Count (t + 4) +
      2220864 * hardinA229457Count (t + 3) - 266256 * hardinA229457Count (t + 2)
