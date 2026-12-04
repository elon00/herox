import LeanVerify.Transitions
namespace LeanVerify
def heroxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= heroxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
