import LeanVerify.Transitions
namespace LeanVerify
def buddha_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= buddha_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
