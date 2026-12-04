import LeanVerify.Transitions
namespace LeanVerify
def gluonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gluonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
