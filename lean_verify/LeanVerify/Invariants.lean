import LeanVerify.Transitions
namespace LeanVerify
def horus_eye_visualizerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= horus_eye_visualizerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
