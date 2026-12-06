import LeanVerify.Correctness
namespace LeanVerify
def echinoidea_urchin_shieldInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (echinoidea_urchin_shieldMint echinoidea_urchin_shieldInit 2 (2 * echinoidea_urchin_shieldUnitCostWei)).isSome = true := by decide
example : echinoidea_urchin_shieldMint { echinoidea_urchin_shieldInit with locked := 2 } 1 echinoidea_urchin_shieldUnitCostWei = none := by decide
example : echinoidea_urchin_shieldAcceptOwner echinoidea_urchin_shieldInit 0 = none := by decide
end LeanVerify
