-- Grounded in arbiter-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def arbiter_runUnitCostWei : Nat := 100000
def arbiter_runMaxCap : Nat := 10000
def arbiter_runDecimals : Nat := 18
inductive ArbiterRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
