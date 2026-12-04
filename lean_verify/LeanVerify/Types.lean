-- Grounded in edgex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def edgexUnitCostWei : Nat := 1
def edgexMaxCap : Nat := 10000
def edgexDecimals : Nat := 9
inductive EdgexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
