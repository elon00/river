import LeanVerify.Correctness
namespace LeanVerify
def riverInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (riverMint riverInit 2 (2 * riverUnitCostWei)).isSome = true := by decide
example : riverMint { riverInit with locked := 2 } 1 riverUnitCostWei = none := by decide
example : riverAcceptOwner riverInit 0 = none := by decide
end LeanVerify
