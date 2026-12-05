import LeanVerify.Transitions
namespace LeanVerify
def craftx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= craftx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
