import LeanVerify.Transitions
namespace LeanVerify
def panthera_stealth_zkpSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= panthera_stealth_zkpMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
