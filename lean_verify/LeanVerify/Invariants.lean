import LeanVerify.Transitions
namespace LeanVerify
def hermes_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hermes_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
