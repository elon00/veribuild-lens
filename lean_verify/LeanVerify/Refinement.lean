import LeanVerify.Correctness
namespace LeanVerify
def veribuild_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veribuild_lensMint veribuild_lensInit 2 (2 * veribuild_lensUnitCostWei)).isSome = true := by decide
example : veribuild_lensMint { veribuild_lensInit with locked := 2 } 1 veribuild_lensUnitCostWei = none := by decide
example : veribuild_lensAcceptOwner veribuild_lensInit 0 = none := by decide
end LeanVerify
