import LeanVerify.Transitions
namespace LeanVerify
def interledSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= interledMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
