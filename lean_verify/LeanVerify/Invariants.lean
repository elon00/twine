import LeanVerify.Transitions
namespace LeanVerify
def twineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= twineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
