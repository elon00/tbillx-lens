-- Grounded in tbillx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tbillx_lensUnitCostWei : Nat := 100000
def tbillx_lensMaxCap : Nat := 10000
def tbillx_lensDecimals : Nat := 18
inductive TbillxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
