-- Grounded in batcher-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def batcher_lensUnitCostWei : Nat := 100000
def batcher_lensMaxCap : Nat := 10000
def batcher_lensDecimals : Nat := 18
inductive BatcherLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
