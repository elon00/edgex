import LeanVerify.Correctness
namespace LeanVerify
def edgexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (edgexMint edgexInit 2 (2 * edgexUnitCostWei)).isSome = true := by decide
example : edgexMint { edgexInit with locked := 2 } 1 edgexUnitCostWei = none := by decide
example : edgexAcceptOwner edgexInit 0 = none := by decide
end LeanVerify
