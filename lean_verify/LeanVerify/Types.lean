-- Grounded in web3-ai-platform (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def web3_ai_platformUnitCostWei : Nat := 100000
def web3_ai_platformMaxCap : Nat := 10000
def web3_ai_platformDecimals : Nat := 18
inductive Web3AiPlatformErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
