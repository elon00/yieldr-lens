-- Grounded in yieldr-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def yieldr_lensUnitCostWei : Nat := 100000
def yieldr_lensMaxCap : Nat := 10000
def yieldr_lensDecimals : Nat := 18
inductive YieldrLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
