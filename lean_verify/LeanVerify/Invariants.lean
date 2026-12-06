import LeanVerify.Transitions
namespace LeanVerify
def tbillx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tbillx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
