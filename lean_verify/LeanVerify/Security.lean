import LeanVerify.Invariants
namespace LeanVerify
theorem stonex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stonexMint st amt val = none := by
  simp [stonexMint, hLock]

theorem stonex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stonexUnitCostWei) : stonexMint st amt val = none := by
  unfold stonexMint
  simp [Nat.not_le_of_lt hUnder]

theorem stonex_zero_owner_rejected (st : ContractState) :
    stonexAcceptOwner st 0 = none := by
  simp [stonexAcceptOwner]
end LeanVerify
