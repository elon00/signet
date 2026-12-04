import LeanVerify.Transitions
namespace LeanVerify
def signetSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= signetMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
