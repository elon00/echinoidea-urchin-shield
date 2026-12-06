import LeanVerify.Invariants
namespace LeanVerify
theorem echinoidea_urchin_shield_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : echinoidea_urchin_shieldMint st amt val = none := by
  simp [echinoidea_urchin_shieldMint, hLock]

theorem echinoidea_urchin_shield_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * echinoidea_urchin_shieldUnitCostWei) : echinoidea_urchin_shieldMint st amt val = none := by
  unfold echinoidea_urchin_shieldMint
  simp [Nat.not_le_of_lt hUnder]

theorem echinoidea_urchin_shield_zero_owner_rejected (st : ContractState) :
    echinoidea_urchin_shieldAcceptOwner st 0 = none := by
  simp [echinoidea_urchin_shieldAcceptOwner]
end LeanVerify
