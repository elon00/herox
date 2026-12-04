-- Grounded in herox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def heroxUnitCostWei : Nat := 1
def heroxMaxCap : Nat := 10000
def heroxDecimals : Nat := 9
inductive HeroxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
