import LeanVerify.Invariants
namespace LeanVerify
theorem web3_ai_platform_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : web3_ai_platformMint st amt val = none := by
  simp [web3_ai_platformMint, hLock]

theorem web3_ai_platform_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * web3_ai_platformUnitCostWei) : web3_ai_platformMint st amt val = none := by
  unfold web3_ai_platformMint
  simp [Nat.not_le_of_lt hUnder]

theorem web3_ai_platform_zero_owner_rejected (st : ContractState) :
    web3_ai_platformAcceptOwner st 0 = none := by
  simp [web3_ai_platformAcceptOwner]
end LeanVerify
