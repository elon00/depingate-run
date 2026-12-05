-- Grounded in depingate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def depingate_runUnitCostWei : Nat := 100000
def depingate_runMaxCap : Nat := 10000
def depingate_runDecimals : Nat := 18
inductive DepingateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
