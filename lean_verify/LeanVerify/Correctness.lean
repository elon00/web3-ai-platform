import LeanVerify.Security
namespace LeanVerify
theorem web3_ai_platform_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : web3_ai_platformMint st amt val = some st') :
    st'.totalSupply <= web3_ai_platformMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold web3_ai_platformMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem web3_ai_platform_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : web3_ai_platformMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold web3_ai_platformMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
