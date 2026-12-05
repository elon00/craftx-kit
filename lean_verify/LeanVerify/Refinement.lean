import LeanVerify.Correctness
namespace LeanVerify
def craftx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (craftx_kitMint craftx_kitInit 2 (2 * craftx_kitUnitCostWei)).isSome = true := by decide
example : craftx_kitMint { craftx_kitInit with locked := 2 } 1 craftx_kitUnitCostWei = none := by decide
example : craftx_kitAcceptOwner craftx_kitInit 0 = none := by decide
end LeanVerify
