import LeanVerify.Correctness
namespace LeanVerify
def arbiter_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (arbiter_runMint arbiter_runInit 2 (2 * arbiter_runUnitCostWei)).isSome = true := by decide
example : arbiter_runMint { arbiter_runInit with locked := 2 } 1 arbiter_runUnitCostWei = none := by decide
example : arbiter_runAcceptOwner arbiter_runInit 0 = none := by decide
end LeanVerify
