import LeanVerify.Transitions
namespace LeanVerify
def depingate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= depingate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
