import LeanVerify.Transitions
namespace LeanVerify
def braidSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= braidMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
