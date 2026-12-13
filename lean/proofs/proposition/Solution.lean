-- trureturing-ref: d0c8915c554a5623badd67533bcf3850785be683
import Target
import D5.S1.Recurrence.Algebraic.BarryA080100
theorem wishpool_solution : wishpool_target_prop := by
  intro n
  exact (D5.S1.Recurrence.Algebraic.BarryA080100.result n).1
