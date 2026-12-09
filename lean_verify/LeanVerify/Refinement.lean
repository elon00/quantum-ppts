import LeanVerify.Correctness
namespace LeanVerify
def quantum_pptsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quantum_pptsMint quantum_pptsInit 2 (2 * quantum_pptsUnitCostWei)).isSome = true := by decide
example : quantum_pptsMint { quantum_pptsInit with locked := 2 } 1 quantum_pptsUnitCostWei = none := by decide
example : quantum_pptsAcceptOwner quantum_pptsInit 0 = none := by decide
end LeanVerify
