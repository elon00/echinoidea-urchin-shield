import LeanVerify.State
namespace LeanVerify
def echinoidea_urchin_shieldMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * echinoidea_urchin_shieldUnitCostWei then none
  else if st.totalSupply + amount > echinoidea_urchin_shieldMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def echinoidea_urchin_shieldAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
