-- Grounded in chaumx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chaumx_kitUnitCostWei : Nat := 100000
def chaumx_kitMaxCap : Nat := 10000
def chaumx_kitDecimals : Nat := 18
inductive ChaumxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
