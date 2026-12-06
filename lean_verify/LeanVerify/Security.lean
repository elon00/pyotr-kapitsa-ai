import LeanVerify.Invariants
namespace LeanVerify
theorem pyotr_kapitsa_ai_curve_price_nonzero (supply : Nat) :
    pyotr_kapitsa_aiCurvePrice supply > 0 := by
  unfold pyotr_kapitsa_aiCurvePrice pyotr_kapitsa_aiInitialPrice
  omega

theorem pyotr_kapitsa_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : pyotr_kapitsa_aiDisburse st caller amt = none := by
  simp [pyotr_kapitsa_aiDisburse, hAuth]

theorem pyotr_kapitsa_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : pyotr_kapitsa_aiDisburse st caller amt = none := by
  unfold pyotr_kapitsa_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
