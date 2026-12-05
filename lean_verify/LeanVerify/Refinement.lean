import LeanVerify.Correctness
namespace LeanVerify
def nanopay_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nanopay_lensMint nanopay_lensInit 2 (2 * nanopay_lensUnitCostWei)).isSome = true := by decide
example : nanopay_lensMint { nanopay_lensInit with locked := 2 } 1 nanopay_lensUnitCostWei = none := by decide
example : nanopay_lensAcceptOwner nanopay_lensInit 0 = none := by decide
end LeanVerify
