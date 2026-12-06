import LeanVerify.Correctness
namespace LeanVerify
def tbillx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tbillx_lensMint tbillx_lensInit 2 (2 * tbillx_lensUnitCostWei)).isSome = true := by decide
example : tbillx_lensMint { tbillx_lensInit with locked := 2 } 1 tbillx_lensUnitCostWei = none := by decide
example : tbillx_lensAcceptOwner tbillx_lensInit 0 = none := by decide
end LeanVerify
