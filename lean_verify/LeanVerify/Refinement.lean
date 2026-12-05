import LeanVerify.Correctness
namespace LeanVerify
def depingate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (depingate_runMint depingate_runInit 2 (2 * depingate_runUnitCostWei)).isSome = true := by decide
example : depingate_runMint { depingate_runInit with locked := 2 } 1 depingate_runUnitCostWei = none := by decide
example : depingate_runAcceptOwner depingate_runInit 0 = none := by decide
end LeanVerify
