import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.NumberTheory.PrimeCounting

open scoped Classical

/-- The real numbers whose decimal expansion starts with digit `d`. -/
noncomputable def HymanTwoScaleBand.digitSet (d : ℕ) : Set ℝ :=
  ⋃ j : ℤ, Set.Ico ((d : ℝ) * 10 ^ j) ((d + 1 : ℝ) * 10 ^ j)

/-- Count primes with leading digit `d` through the real cutoff, inclusively. -/
noncomputable def HymanTwoScaleBand.primeLeading (d : ℕ) (N : ℝ) : ℝ :=
  letI := Classical.propDecidable
  (Nat.count (fun p ↦ p.Prime ∧ (p : ℝ) ∈ HymanTwoScaleBand.digitSet d) (⌊N⌋₊ + 1) : ℝ)

noncomputable def HymanTwoScaleBand.K (N : ℝ) : ℕ := ⌊Real.logb 10 N⌋₊
noncomputable def HymanTwoScaleBand.η (N : ℝ) : ℝ := N / (10 : ℝ) ^ HymanTwoScaleBand.K N

noncomputable def HymanTwoScaleBand.m (s : ℝ) : ℕ := ⌊s⌋₊
noncomputable def HymanTwoScaleBand.f (s : ℝ) : ℝ := s - HymanTwoScaleBand.m s

noncomputable def HymanTwoScaleBand.A (d : ℕ) : ℝ :=
  (d + 1 : ℝ) * Real.log (d + 1) - d * Real.log d
noncomputable def HymanTwoScaleBand.B (s : ℝ) : ℝ :=
  s * Real.log s - HymanTwoScaleBand.m s * Real.log (HymanTwoScaleBand.m s)
noncomputable def HymanTwoScaleBand.cDigit (d : ℕ) : ℝ :=
  (10 / 9 - HymanTwoScaleBand.A d / Real.log 10) / 9

noncomputable def HymanTwoScaleBand.D (d : ℕ) (s : ℝ) : ℝ :=
  1 / 9 + ((if d < HymanTwoScaleBand.m s then 1 else 0) +
    (if d = HymanTwoScaleBand.m s then HymanTwoScaleBand.f s else 0))

noncomputable def HymanTwoScaleBand.E (d : ℕ) (s : ℝ) : ℝ :=
  1 / 9 + HymanTwoScaleBand.cDigit d * Real.log 10 +
    (if d < HymanTwoScaleBand.m s then 1 - HymanTwoScaleBand.A d else 0) +
    (if d = HymanTwoScaleBand.m s then HymanTwoScaleBand.f s - HymanTwoScaleBand.B s else 0)

/-- The significand-scale term in equation (3). -/
noncomputable def HymanTwoScaleBand.P (d : ℕ) (s : ℝ) : ℝ :=
  (1 + 9 * (if d < HymanTwoScaleBand.m s then 1 else 0) +
    9 * (if d = HymanTwoScaleBand.m s then HymanTwoScaleBand.f s else 0)) / (9 * s)

/-- The decade-scale correction in equation (4). -/
noncomputable def HymanTwoScaleBand.Φ (d : ℕ) (s : ℝ) : ℝ :=
  HymanTwoScaleBand.P d s / Real.log 10 *
    (HymanTwoScaleBand.E d s / HymanTwoScaleBand.D d s - (1 - Real.log s))

/-- Hyman's Open Problem 1, with one bound for all real cutoffs and all nine digits. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧
    ∀ (N : ℝ), (10 : ℝ) ^ 19 ≤ N → ∀ d : ℕ, 1 ≤ d → d ≤ 9 →
      |HymanTwoScaleBand.primeLeading d N / (Nat.primeCounting ⌊N⌋₊ : ℝ) -
        HymanTwoScaleBand.P d (HymanTwoScaleBand.η N) -
        HymanTwoScaleBand.Φ d (HymanTwoScaleBand.η N) / (HymanTwoScaleBand.K N : ℝ)| ≤
        C / (HymanTwoScaleBand.K N : ℝ) ^ 2
