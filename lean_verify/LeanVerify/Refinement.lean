import LeanVerify.Correctness
namespace LeanVerify
def stonexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stonexMint stonexInit 2 (2 * stonexUnitCostWei)).isSome = true := by decide
example : stonexMint { stonexInit with locked := 2 } 1 stonexUnitCostWei = none := by decide
example : stonexAcceptOwner stonexInit 0 = none := by decide
end LeanVerify
