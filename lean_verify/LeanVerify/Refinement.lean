import LeanVerify.Correctness
namespace LeanVerify
def stakeaggInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stakeaggMint stakeaggInit 2 (2 * stakeaggUnitCostWei)).isSome = true := by decide
example : stakeaggMint { stakeaggInit with locked := 2 } 1 stakeaggUnitCostWei = none := by decide
example : stakeaggAcceptOwner stakeaggInit 0 = none := by decide
end LeanVerify
