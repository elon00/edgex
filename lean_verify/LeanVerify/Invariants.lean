import LeanVerify.Transitions
namespace LeanVerify
def edgexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= edgexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
