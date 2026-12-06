import LeanVerify.Security
namespace LeanVerify
theorem rhino_armored_smart_contract_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : rhino_armored_smart_contractMint st amt val = some st') :
    st'.totalSupply <= rhino_armored_smart_contractMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold rhino_armored_smart_contractMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem rhino_armored_smart_contract_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : rhino_armored_smart_contractMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold rhino_armored_smart_contractMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
