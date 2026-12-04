-- Grounded in eigenmesh (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def eigenmeshUnitCostWei : Nat := 100000
def eigenmeshMaxCap : Nat := 10000
def eigenmeshDecimals : Nat := 18
inductive EigenmeshErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
