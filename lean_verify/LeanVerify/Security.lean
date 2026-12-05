import LeanVerify.Invariants
namespace LeanVerify
theorem craftx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : craftx_kitMint st amt val = none := by
  simp [craftx_kitMint, hLock]

theorem craftx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * craftx_kitUnitCostWei) : craftx_kitMint st amt val = none := by
  unfold craftx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem craftx_kit_zero_owner_rejected (st : ContractState) :
    craftx_kitAcceptOwner st 0 = none := by
  simp [craftx_kitAcceptOwner]
end LeanVerify
