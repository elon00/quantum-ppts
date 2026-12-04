import LeanVerify.Invariants
namespace LeanVerify
theorem quantum_ppts_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quantum_pptsMint st amt val = none := by
  simp [quantum_pptsMint, hLock]

theorem quantum_ppts_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quantum_pptsUnitCostWei) : quantum_pptsMint st amt val = none := by
  unfold quantum_pptsMint
  simp [Nat.not_le_of_lt hUnder]

theorem quantum_ppts_zero_owner_rejected (st : ContractState) :
    quantum_pptsAcceptOwner st 0 = none := by
  simp [quantum_pptsAcceptOwner]
end LeanVerify
