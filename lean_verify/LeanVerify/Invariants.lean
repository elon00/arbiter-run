import LeanVerify.Transitions
namespace LeanVerify
def arbiter_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= arbiter_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
