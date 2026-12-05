import LeanVerify.Transitions
namespace LeanVerify
def pyotr_kapitsa_aiCurvePrice (supply : Nat) : Nat :=
  pyotr_kapitsa_aiInitialPrice + pyotr_kapitsa_aiSlope * supply
end LeanVerify
