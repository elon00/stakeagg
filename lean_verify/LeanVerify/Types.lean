-- Grounded in stakeagg (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stakeaggUnitCostWei : Nat := 100000
def stakeaggMaxCap : Nat := 10000
def stakeaggDecimals : Nat := 18
inductive StakeaggErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
