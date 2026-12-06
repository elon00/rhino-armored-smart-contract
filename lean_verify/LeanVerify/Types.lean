-- Grounded in rhino-armored-smart-contract (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rhino_armored_smart_contractUnitCostWei : Nat := 100000
def rhino_armored_smart_contractMaxCap : Nat := 10000
def rhino_armored_smart_contractDecimals : Nat := 18
inductive RhinoArmoredSmartContractErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
