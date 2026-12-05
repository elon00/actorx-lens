import LeanVerify.Correctness
namespace LeanVerify
def actorx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (actorx_lensMint actorx_lensInit 2 (2 * actorx_lensUnitCostWei)).isSome = true := by decide
example : actorx_lensMint { actorx_lensInit with locked := 2 } 1 actorx_lensUnitCostWei = none := by decide
example : actorx_lensAcceptOwner actorx_lensInit 0 = none := by decide
end LeanVerify
