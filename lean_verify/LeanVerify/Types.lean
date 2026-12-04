-- Grounded in poise (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def poiseUnitCostWei : Nat := 1
def poiseMaxCap : Nat := 10000
def poiseDecimals : Nat := 9
inductive PoiseErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
