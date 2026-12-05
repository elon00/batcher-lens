import LeanVerify.Correctness
namespace LeanVerify
def batcher_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (batcher_lensMint batcher_lensInit 2 (2 * batcher_lensUnitCostWei)).isSome = true := by decide
example : batcher_lensMint { batcher_lensInit with locked := 2 } 1 batcher_lensUnitCostWei = none := by decide
example : batcher_lensAcceptOwner batcher_lensInit 0 = none := by decide
end LeanVerify
