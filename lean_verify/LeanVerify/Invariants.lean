import LeanVerify.Transitions
namespace LeanVerify
def poiseSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= poiseMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
