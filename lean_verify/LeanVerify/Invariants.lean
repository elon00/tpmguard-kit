import LeanVerify.Transitions
namespace LeanVerify
def tpmguard_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tpmguard_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
