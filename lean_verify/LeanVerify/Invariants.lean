import LeanVerify.Transitions
namespace LeanVerify
def merqleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= merqleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
