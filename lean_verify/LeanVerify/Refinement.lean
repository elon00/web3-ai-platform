import LeanVerify.Correctness
namespace LeanVerify
def web3_ai_platformInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (web3_ai_platformMint web3_ai_platformInit 2 (2 * web3_ai_platformUnitCostWei)).isSome = true := by decide
example : web3_ai_platformMint { web3_ai_platformInit with locked := 2 } 1 web3_ai_platformUnitCostWei = none := by decide
example : web3_ai_platformAcceptOwner web3_ai_platformInit 0 = none := by decide
end LeanVerify
