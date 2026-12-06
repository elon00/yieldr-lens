import LeanVerify.Correctness
namespace LeanVerify
def yieldr_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (yieldr_lensMint yieldr_lensInit 2 (2 * yieldr_lensUnitCostWei)).isSome = true := by decide
example : yieldr_lensMint { yieldr_lensInit with locked := 2 } 1 yieldr_lensUnitCostWei = none := by decide
example : yieldr_lensAcceptOwner yieldr_lensInit 0 = none := by decide
end LeanVerify
