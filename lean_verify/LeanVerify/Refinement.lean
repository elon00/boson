import LeanVerify.Correctness
namespace LeanVerify
def bosonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bosonMint bosonInit 2 (2 * bosonUnitCostWei)).isSome = true := by decide
example : bosonMint { bosonInit with locked := 2 } 1 bosonUnitCostWei = none := by decide
example : bosonAcceptOwner bosonInit 0 = none := by decide
end LeanVerify
