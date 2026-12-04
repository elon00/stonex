-- Grounded in stonex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stonexUnitCostWei : Nat := 1
def stonexMaxCap : Nat := 10000
def stonexDecimals : Nat := 9
inductive StonexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
