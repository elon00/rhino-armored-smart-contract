import LeanVerify.Correctness
namespace LeanVerify
def rhino_armored_smart_contractInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rhino_armored_smart_contractMint rhino_armored_smart_contractInit 2 (2 * rhino_armored_smart_contractUnitCostWei)).isSome = true := by decide
example : rhino_armored_smart_contractMint { rhino_armored_smart_contractInit with locked := 2 } 1 rhino_armored_smart_contractUnitCostWei = none := by decide
example : rhino_armored_smart_contractAcceptOwner rhino_armored_smart_contractInit 0 = none := by decide
end LeanVerify
