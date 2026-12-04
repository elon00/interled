-- Grounded in interled (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def interledUnitCostWei : Nat := 1
def interledMaxCap : Nat := 10000
def interledDecimals : Nat := 9
inductive InterledErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
