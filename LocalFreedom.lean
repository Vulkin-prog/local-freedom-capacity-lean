module

public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Data.Int.Order.Lemmas
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-!
# Separating quadratic readings

Lemma 3.1 of Brice Pouly, DOI 10.5281/zenodo.23319030.
The factorization below gives the divisibility for any integer divisor.
The restriction to the three types is needed only to rule out zero.
-/
namespace LocalFreedom
@[expose] public section

def Allowed (d : ℤ) : Prop := d = -1 ∨ d = -2 ∨ d = 2

def resultant (d e v : ℤ) : ℤ :=
  v^4 - 2*(d+e)*v^2 + (d-e)^2

/-- A factorization avoiding the use of division modulo the common divisor. -/
theorem factorization (x y d e : ℤ) :
    resultant d e (x-y) =
      ((x^2-d)-(y^2-e))^2 - (4*y*(x-y))*(x^2-d) + (4*x*(x-y))*(y^2-e) := by
  unfold resultant
  ring

theorem divisor {p x y d e : ℤ} (hx : p ∣ x^2-d) (hy : p ∣ y^2-e) :
    p ∣ resultant d e (x-y) := by
  rw [factorization, sq ((x^2-d)-(y^2-e))]
  exact dvd_add (dvd_sub (dvd_mul_of_dvd_left (dvd_sub hx hy) _)
    (dvd_mul_of_dvd_right hx _)) (dvd_mul_of_dvd_right hy _)

theorem size {d e : ℤ} (hd : -2 ≤ d ∧ d ≤ 2) (he : -2 ≤ e ∧ e ≤ 2) (v : ℤ) :
    |resultant d e v| ≤ (v^2 + 4)^2 := by
  obtain ⟨hd₁,hd₂⟩ := hd
  obtain ⟨he₁,he₂⟩ := he
  have hv := sq_nonneg v
  have h₁ := mul_nonneg (show 0 ≤ 8 - 2*(d+e) by omega) hv
  have h₂ := mul_nonneg (show 0 ≤ 8 + 2*(d+e) by omega) hv
  have h₃ := mul_nonneg (show 0 ≤ 4 - (d-e) by omega) (show 0 ≤ 4 + (d-e) by omega)
  unfold resultant
  rw [abs_le]
  constructor
  · nlinarith only [h₁, sq_nonneg (d-e), sq_nonneg (v^2)]
  · nlinarith only [h₂, h₃]

theorem positive_of_negative {d e v : ℤ} (hd : d < 0) (hne : v ≠ 0) :
    0 < resultant d e v := by
  have hv := sq_pos_of_ne_zero hne
  unfold resultant
  nlinarith only [sq_nonneg (v^2 + d-e), mul_pos (neg_pos.mpr hd) hv]

theorem nonzero {d e v : ℤ} (hd : Allowed d) (he : Allowed e)
    (hne : v ≠ 0 ∨ d ≠ e) : resultant d e v ≠ 0 := by
  by_cases hv : v = 0
  · have : d ≠ e := hne.resolve_left (not_not.mpr hv)
    simp [resultant, hv, sub_ne_zero.mpr this]
  by_cases h₁ : d < 0
  · exact (positive_of_negative h₁ hv).ne'
  by_cases h₂ : e < 0
  · rw [show resultant d e v = resultant e d v by unfold resultant; ring]
    exact (positive_of_negative h₂ hv).ne'
  unfold Allowed at hd he
  have hd' : d = 2 := by omega
  have he' : e = 2 := by omega
  rw [hd', he', show resultant 2 2 v = v^2 * (v^2 - 8) by unfold resultant; ring]
  apply mul_ne_zero (pow_ne_zero 2 hv)
  intro h
  have hsq : v^2 = 8 := by omega
  have lo : -2 ≤ v := by
    by_contra! hlt
    nlinarith [show v ≤ -3 by omega]
  have hi : v ≤ 2 := by
    by_contra! hgt
    nlinarith [show 3 ≤ v by omega]
  nlinarith [mul_nonneg (sub_nonneg.mpr hi) (show 0 ≤ v+2 by omega)]

/-- Every common divisor of two distinct typed shifts divides the displayed
nonzero integer. In particular this applies to every common prime factor. -/
theorem separation {p u t s d e : ℤ} (hd : Allowed d) (he : Allowed e)
    (hne : (t,d) ≠ (s,e))
    (ht : p ∣ (u+t)^2 - d) (hs : p ∣ (u+s)^2 - e) :
    p ∣ resultant d e (t-s) ∧ resultant d e (t-s) ≠ 0 ∧
      |resultant d e (t-s)| ≤ ((t-s)^2+4)^2 := by
  have h := divisor ht hs
  rw [show (u+t)-(u+s) = t-s by ring] at h
  refine ⟨h, nonzero hd he ?_, size ?_ ?_ _⟩
  · by_cases hts : t = s
    · exact Or.inr (fun heq => hne (Prod.ext hts heq))
    exact Or.inl (sub_ne_zero.mpr hts)
  · unfold Allowed at hd
    omega
  · unfold Allowed at he
    omega

end
end LocalFreedom
