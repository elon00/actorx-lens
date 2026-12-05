-- Grounded in actorx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def actorx_lensUnitCostWei : Nat := 100000
def actorx_lensMaxCap : Nat := 10000
def actorx_lensDecimals : Nat := 18
inductive ActorxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
