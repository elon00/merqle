-- Grounded in merqle (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def merqleUnitCostWei : Nat := 100000
def merqleMaxCap : Nat := 10000
def merqleDecimals : Nat := 18
inductive MerqleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
