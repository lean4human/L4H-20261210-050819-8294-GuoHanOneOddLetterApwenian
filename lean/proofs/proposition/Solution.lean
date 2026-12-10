-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.Apwenian.GuoHan

private theorem guoHanPeriodDoubling_eq (n : ℕ) :
    guoHanPeriodDoubling n =
      D5.S3.Combinatorics.Apwenian.GuoHanDefs.periodDoubling n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [guoHanPeriodDoubling, D5.S3.Combinatorics.Apwenian.GuoHanDefs.periodDoubling] <;>
      split_ifs with hEven <;>
      first | rfl | rw [ih (n / 2) (by omega)]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop,
    D5.S3.Combinatorics.Apwenian.GuoHanDefs.claim,
    guoHanIsApwenian, D5.S3.Combinatorics.Apwenian.GuoHanDefs.IsApwenian,
    guoHanPeriodDoubling_eq] using D5.S3.Combinatorics.Apwenian.GuoHan.result
