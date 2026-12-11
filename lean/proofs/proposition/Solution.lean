-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.Potts.SquareStripDefects.HardinA229457Strip

open D5.S3.StatisticalMechanics.Potts.SquareStripDefects
open D5.S3.StatisticalMechanics.Potts.StripDefects

private theorem hardinA229457_count_eq (n : ℕ) :
    hardinA229457Count n = HardinA229457Strip.a n := by
  have hHorizontal : hardinA229457Horizontal = HardinA229584StripData.horizontal := by
    rfl
  have hVertical : hardinA229457Vertical = ProperTransfer.between := by
    first | rfl | decide +kernel
  have hTail (r : Fin 6 → Fin 3) (rows : List (Fin 6 → Fin 3)) :
      hardinA229457TailDefects r rows =
        DefectTransfer.tailDefects hardinA229457Horizontal hardinA229457Vertical r rows := by
    induction rows generalizing r with
    | nil => rfl
    | cons s rows ih =>
        simp only [hardinA229457TailDefects, DefectTransfer.tailDefects, ih,
          hardinA229457BondDefects, DefectTransfer.bondDefects]
  have hDefects (rows : List (Fin 6 → Fin 3)) :
      hardinA229457Defects rows =
        DefectTransfer.defects hardinA229457Horizontal hardinA229457Vertical rows := by
    cases rows with
    | nil => rfl
    | cons r rows =>
        simp only [hardinA229457Defects, DefectTransfer.defects, hTail,
          hardinA229457BondDefects, DefectTransfer.bondDefects]
  classical
  unfold hardinA229457Count HardinA229457Strip.a
  apply congrArg Finset.card
  ext f
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, hDefects, hHorizontal, hVertical]
  <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro t
  simpa only [hardinA229457_count_eq] using (HardinA229457Strip.result t)
