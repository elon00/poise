import LeanVerify.Correctness
namespace LeanVerify
def poiseInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (poiseMint poiseInit 2 (2 * poiseUnitCostWei)).isSome = true := by decide
example : poiseMint { poiseInit with locked := 2 } 1 poiseUnitCostWei = none := by decide
example : poiseAcceptOwner poiseInit 0 = none := by decide
end LeanVerify
