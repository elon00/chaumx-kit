import LeanVerify.Invariants
namespace LeanVerify
theorem chaumx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chaumx_kitMint st amt val = none := by
  simp [chaumx_kitMint, hLock]

theorem chaumx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chaumx_kitUnitCostWei) : chaumx_kitMint st amt val = none := by
  unfold chaumx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem chaumx_kit_zero_owner_rejected (st : ContractState) :
    chaumx_kitAcceptOwner st 0 = none := by
  simp [chaumx_kitAcceptOwner]
end LeanVerify
