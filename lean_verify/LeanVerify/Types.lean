-- Grounded in my-library (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def my_libraryUnitCostWei : Nat := 100000
def my_libraryMaxCap : Nat := 10000
def my_libraryDecimals : Nat := 18
inductive MyLibraryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
