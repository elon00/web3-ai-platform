import LeanVerify.Transitions
namespace LeanVerify
def web3_ai_platformSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= web3_ai_platformMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
