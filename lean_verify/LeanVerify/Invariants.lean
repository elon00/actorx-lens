import LeanVerify.Transitions
namespace LeanVerify
def actorx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= actorx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
