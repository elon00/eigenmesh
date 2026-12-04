import LeanVerify.Correctness
namespace LeanVerify
def eigenmeshInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (eigenmeshMint eigenmeshInit 2 (2 * eigenmeshUnitCostWei)).isSome = true := by decide
example : eigenmeshMint { eigenmeshInit with locked := 2 } 1 eigenmeshUnitCostWei = none := by decide
example : eigenmeshAcceptOwner eigenmeshInit 0 = none := by decide
end LeanVerify
