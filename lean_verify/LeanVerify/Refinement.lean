import LeanVerify.Correctness
namespace LeanVerify
def twineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (twineMint twineInit 2 (2 * twineUnitCostWei)).isSome = true := by decide
example : twineMint { twineInit with locked := 2 } 1 twineUnitCostWei = none := by decide
example : twineAcceptOwner twineInit 0 = none := by decide
end LeanVerify
