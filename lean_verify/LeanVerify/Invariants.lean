import LeanVerify.Transitions
namespace LeanVerify
def echinoidea_urchin_shieldSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= echinoidea_urchin_shieldMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
