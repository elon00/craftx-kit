-- Grounded in craftx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def craftx_kitUnitCostWei : Nat := 100000
def craftx_kitMaxCap : Nat := 10000
def craftx_kitDecimals : Nat := 18
inductive CraftxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
