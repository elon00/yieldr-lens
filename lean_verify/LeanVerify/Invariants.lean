import LeanVerify.Transitions
namespace LeanVerify
def yieldr_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= yieldr_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
