-- Grounded in veribuild-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veribuild_lensUnitCostWei : Nat := 100000
def veribuild_lensMaxCap : Nat := 10000
def veribuild_lensDecimals : Nat := 18
inductive VeribuildLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
