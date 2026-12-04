import LeanVerify.Correctness
namespace LeanVerify
def merqleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (merqleMint merqleInit 2 (2 * merqleUnitCostWei)).isSome = true := by decide
example : merqleMint { merqleInit with locked := 2 } 1 merqleUnitCostWei = none := by decide
example : merqleAcceptOwner merqleInit 0 = none := by decide
end LeanVerify
