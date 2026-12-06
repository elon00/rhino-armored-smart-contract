import LeanVerify.Transitions
namespace LeanVerify
def rhino_armored_smart_contractSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rhino_armored_smart_contractMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
