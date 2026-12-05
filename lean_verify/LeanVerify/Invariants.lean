import LeanVerify.Transitions
namespace LeanVerify
def chaumx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chaumx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
