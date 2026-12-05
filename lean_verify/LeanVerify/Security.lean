import LeanVerify.Invariants
namespace LeanVerify
theorem batcher_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : batcher_lensMint st amt val = none := by
  simp [batcher_lensMint, hLock]

theorem batcher_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * batcher_lensUnitCostWei) : batcher_lensMint st amt val = none := by
  unfold batcher_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem batcher_lens_zero_owner_rejected (st : ContractState) :
    batcher_lensAcceptOwner st 0 = none := by
  simp [batcher_lensAcceptOwner]
end LeanVerify
