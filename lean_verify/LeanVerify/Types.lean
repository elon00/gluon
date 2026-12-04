-- Grounded in gluon (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gluonUnitCostWei : Nat := 1
def gluonMaxCap : Nat := 10000
def gluonDecimals : Nat := 9
inductive GluonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
