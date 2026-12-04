-- Grounded in braid (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def braidUnitCostWei : Nat := 1
def braidMaxCap : Nat := 10000
def braidDecimals : Nat := 9
inductive BraidErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
