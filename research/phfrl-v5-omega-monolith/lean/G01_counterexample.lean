import Mathlib

namespace PHFRL.V5.G01

/--
A rank-deficient readout observes only z₁.  For independent Rademacher
coordinates z₁,z₂, every affine linear prediction a*z₁+b of z₂ has
mean-squared error at least 1.  This contradicts the unrestricted G-01
formula at eps_parity = 1, which predicts zero error for Tr(Σ)=2.
The four summands are the four equally likely pairs (z₁,z₂) ∈ {±1}².
-/
theorem rank_deficient_readout_affine_mse_lower_bound (a b : ℝ) :
    1 ≤
      ((1 - a - b) ^ 2
        + (-1 - a - b) ^ 2
        + (1 + a - b) ^ 2
        + (-1 + a - b) ^ 2) / 4 := by
  nlinarith [sq_nonneg a, sq_nonneg b]

/-- The lower bound is attained by the zero predictor. -/
theorem rank_deficient_readout_affine_mse_attained :
    ((1 - (0 : ℝ) - 0) ^ 2
      + (-1 - 0 - 0) ^ 2
      + (1 + 0 - 0) ^ 2
      + (-1 + 0 - 0) ^ 2) / 4 = 1 := by
  norm_num

/-- The G-01 claimed residual formula is zero when eps_parity = 1. -/
theorem g01_claimed_residual_at_perfect_parity :
    (1 - (1 : ℝ) ^ 2) * 2 = 0 := by
  norm_num

/--
Counterexample certificate: the actual optimal affine readout error is at
least 1, whereas the claimed unrestricted formula gives 0.
-/
theorem g01_unrestricted_mse_formula_counterexample :
    ∀ a b : ℝ,
      ((1 - a - b) ^ 2
        + (-1 - a - b) ^ 2
        + (1 + a - b) ^ 2
        + (-1 + a - b) ^ 2) / 4
        ≠ (1 - (1 : ℝ) ^ 2) * 2 := by
  intro a b
  have h := rank_deficient_readout_affine_mse_lower_bound a b
  norm_num
  linarith

end PHFRL.V5.G01
