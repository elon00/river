-- Grounded in river (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def riverUnitCostWei : Nat := 1
def riverMaxCap : Nat := 10000
def riverDecimals : Nat := 9
inductive RiverErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
