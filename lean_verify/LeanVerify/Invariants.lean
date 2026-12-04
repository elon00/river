import LeanVerify.Transitions
namespace LeanVerify
def riverSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= riverMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
