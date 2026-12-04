import LeanVerify.Transitions
namespace LeanVerify
def quantum_pptsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quantum_pptsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
