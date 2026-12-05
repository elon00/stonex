import LeanVerify.Transitions
namespace LeanVerify
def stonexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stonexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
