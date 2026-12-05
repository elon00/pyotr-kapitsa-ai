import LeanVerify.Correctness
namespace LeanVerify
def pyotr_kapitsa_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (pyotr_kapitsa_aiDisburse pyotr_kapitsa_aiInitReserve 7 200).isSome = true := by decide
example : pyotr_kapitsa_aiDisburse pyotr_kapitsa_aiInitReserve 9 200 = none := by decide
example : pyotr_kapitsa_aiDisburse pyotr_kapitsa_aiInitReserve 7 600 = none := by decide
end LeanVerify
