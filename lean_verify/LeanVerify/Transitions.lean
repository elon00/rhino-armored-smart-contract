import LeanVerify.State
namespace LeanVerify
def rhino_armored_smart_contractMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * rhino_armored_smart_contractUnitCostWei then none
  else if st.totalSupply + amount > rhino_armored_smart_contractMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def rhino_armored_smart_contractAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
