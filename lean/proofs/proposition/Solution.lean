-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Analytic.Asymptotics.PrimeDigits.CertifiedBand
import Mathlib.Tactic.NormNum

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨3, by norm_num, ?_⟩
  intro N hN d hDigitMin hDigitMax
  exact le_of_lt (Hyman.strict_band hN hDigitMin hDigitMax).2
