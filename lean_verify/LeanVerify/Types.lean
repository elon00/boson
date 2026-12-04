-- Grounded in boson (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bosonUnitCostWei : Nat := 1
def bosonMaxCap : Nat := 10000
def bosonDecimals : Nat := 9
inductive BosonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
