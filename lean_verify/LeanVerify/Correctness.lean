import LeanVerify.Security
namespace LeanVerify
theorem echinoidea_urchin_shield_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : echinoidea_urchin_shieldMint st amt val = some st') :
    st'.totalSupply <= echinoidea_urchin_shieldMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold echinoidea_urchin_shieldMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem echinoidea_urchin_shield_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : echinoidea_urchin_shieldMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold echinoidea_urchin_shieldMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
