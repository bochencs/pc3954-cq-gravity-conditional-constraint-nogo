import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Analytic core of the conditional momentum obstruction. The scalar
integral uses the joint law of the classical output and the spectral
measurement. The variable x denotes a change in translation momentum.
-/

open Filter MeasureTheory
open scoped Topology

namespace Momentum

theorem gap_bound {x p : ℝ} (hp : 0 < p) (h : x = 0 ∨ p ≤ |x|) :
    |x| ≤ x ^ 2 / p := by
  apply (le_div_iff₀ hp).2
  rcases h with rfl | hx
  · simp
  · calc
      |x| * p ≤ |x| * |x| := mul_le_mul_of_nonneg_left hx (abs_nonneg _)
      _ = x ^ 2 := by rw [← sq, sq_abs]

theorem cutoff_bound {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {f g : Ω → ℝ} {ε C t : ℝ} (ht : 0 < t) (he : 0 < ε)
    (hf : ∀ᵐ z ∂μ, |f z| ≤ ε) (hg : Integrable g μ)
    (hfg : Integrable (fun z => f z * g z) μ)
    (hm : (∫ z, |g z| ∂μ) ≤ C * t) :
    |(∫ z, f z * g z ∂μ) / t| ≤ ε * C := by
  rw [abs_div, abs_of_pos ht, div_le_iff₀ ht]
  calc
    _ ≤ ∫ z, |f z * g z| ∂μ := abs_integral_le_integral_abs
    _ ≤ ∫ z, ε * |g z| ∂μ := by
      apply integral_mono_ae hfg.abs (hg.abs.const_mul ε)
      filter_upwards [hf] with z hz
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_right hz (abs_nonneg _)
    _ ≤ _ := by
      rw [integral_const_mul, mul_assoc]
      exact mul_le_mul_of_nonneg_left hm he.le

/-- u and v are the normalized means for the positive and negative
momentum branches. The two equalities are the crossed physical tests. -/
theorem crossed {p u₁ u₂ v₁ v₂ r₁ r₂ : ℝ}
    (h₁ : p * (u₁ - v₂) + r₁ = 0)
    (h₂ : p * (u₂ - v₁) + r₂ = 0) :
    2 * p * ((u₁ + v₁) / 2 - (u₂ + v₂) / 2) = r₂ - r₁ := by
  linarith

/-- No branchwise limit or uniformity in the cutoff radius is required. -/
structure Test (p a b : ℝ) where
  u₁ : ℝ → ℝ → ℝ
  u₂ : ℝ → ℝ → ℝ
  v₁ : ℝ → ℝ → ℝ
  v₂ : ℝ → ℝ → ℝ
  r₁ : ℝ → ℝ → ℝ
  r₂ : ℝ → ℝ → ℝ
  C : ℝ
  pos : 0 < p
  first : ∀ ε : ℝ, 0 < ε →
    Tendsto (fun t => (u₁ ε t + v₁ ε t) / 2) (𝓝[>] (0 : ℝ)) (𝓝 a)
  second : ∀ ε : ℝ, 0 < ε →
    Tendsto (fun t => (u₂ ε t + v₂ ε t) / 2) (𝓝[>] (0 : ℝ)) (𝓝 b)
  constraints : ∀ ε : ℝ, 0 < ε → ∀ᶠ t in 𝓝[>] (0 : ℝ),
    p * (u₁ ε t - v₂ ε t) + r₁ ε t = 0 ∧
    p * (u₂ ε t - v₁ ε t) + r₂ ε t = 0 ∧
    |r₁ ε t| ≤ ε * C ∧ |r₂ ε t| ≤ ε * C

theorem rigidity {p a b : ℝ} (w : Test p a b) : a = b := by
  have bound (ε : ℝ) (he : 0 < ε) : |2 * p * (a - b)| ≤ ε * w.C + ε * w.C := by
    apply le_of_tendsto (((w.first ε he).sub (w.second ε he)).const_mul (2 * p)).abs
    filter_upwards [w.constraints ε he] with t h
    obtain ⟨h₁, h₂, e₁, e₂⟩ := h
    rw [crossed h₁ h₂]
    exact (abs_sub _ _).trans (add_le_add e₂ e₁)
  have z : |2 * p * (a - b)| ≤ 0 := by
    have he : Tendsto (fun x : ℝ => x) (𝓝[>] (0 : ℝ)) (𝓝 0) :=
      tendsto_nhdsWithin_of_tendsto_nhds tendsto_id
    have hlim := (he.mul_const w.C).add (he.mul_const w.C)
    simp only [zero_mul, add_zero] at hlim
    apply ge_of_tendsto hlim
    filter_upwards [self_mem_nhdsWithin] with ε hε
    exact bound ε hε
  have hz := abs_nonpos_iff.mp z
  exact sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left
    (mul_ne_zero (by norm_num) w.pos.ne'))

/-- Opposite nonzero Maxwell shear rates cannot be the two limits, even
if the magnitude of the momentum gap goes to zero along the sequence. -/
theorem no_maxwell_limit {p a b : ℕ → ℝ} {E : ℝ} (hE : 0 < E)
    (tests : ∀ᶠ n in atTop, Nonempty (Test (p n) (a n) (b n)))
    (ha : Tendsto a atTop (𝓝 (-E))) (hb : Tendsto b atTop (𝓝 E)) : False := by
  have hab : a =ᶠ[atTop] b := by
    filter_upwards [tests] with n hn
    exact rigidity hn.some
  have heq := tendsto_nhds_unique_of_eventuallyEq ha hb hab
  linarith

#print axioms gap_bound
#print axioms cutoff_bound
#print axioms crossed
#print axioms rigidity
#print axioms no_maxwell_limit

end Momentum
