import LeanVerify.Transitions
namespace LeanVerify
def nanopay_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nanopay_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
