-- Grounded in echinoidea-urchin-shield (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def echinoidea_urchin_shieldUnitCostWei : Nat := 100000
def echinoidea_urchin_shieldMaxCap : Nat := 10000
def echinoidea_urchin_shieldDecimals : Nat := 18
inductive EchinoideaUrchinShieldErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
