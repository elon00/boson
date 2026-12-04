import LeanVerify.Transitions
namespace LeanVerify
def bosonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bosonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
