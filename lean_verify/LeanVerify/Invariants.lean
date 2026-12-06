import LeanVerify.Transitions
namespace LeanVerify
def veribuild_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veribuild_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
