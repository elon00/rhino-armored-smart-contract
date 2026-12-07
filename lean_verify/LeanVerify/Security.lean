import LeanVerify.Invariants
namespace LeanVerify
theorem rhino_armored_smart_contract_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rhino_armored_smart_contractMint st amt val = none := by
  simp [rhino_armored_smart_contractMint, hLock]

theorem rhino_armored_smart_contract_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rhino_armored_smart_contractUnitCostWei) : rhino_armored_smart_contractMint st amt val = none := by
  unfold rhino_armored_smart_contractMint
  simp [Nat.not_le_of_lt hUnder]

theorem rhino_armored_smart_contract_zero_owner_rejected (st : ContractState) :
    rhino_armored_smart_contractAcceptOwner st 0 = none := by
  simp [rhino_armored_smart_contractAcceptOwner]
end LeanVerify
