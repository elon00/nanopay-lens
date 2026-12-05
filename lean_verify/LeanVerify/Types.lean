-- Grounded in nanopay-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nanopay_lensUnitCostWei : Nat := 100000
def nanopay_lensMaxCap : Nat := 10000
def nanopay_lensDecimals : Nat := 18
inductive NanopayLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
