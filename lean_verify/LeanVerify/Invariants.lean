import LeanVerify.Transitions
namespace LeanVerify
def eigenmeshSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= eigenmeshMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
