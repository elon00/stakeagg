import LeanVerify.Invariants
namespace LeanVerify
theorem stakeagg_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stakeaggMint st amt val = none := by
  simp [stakeaggMint, hLock]

theorem stakeagg_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stakeaggUnitCostWei) : stakeaggMint st amt val = none := by
  unfold stakeaggMint
  simp [Nat.not_le_of_lt hUnder]

theorem stakeagg_zero_owner_rejected (st : ContractState) :
    stakeaggAcceptOwner st 0 = none := by
  simp [stakeaggAcceptOwner]
end LeanVerify
