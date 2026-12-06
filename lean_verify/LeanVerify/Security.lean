import LeanVerify.Invariants
namespace LeanVerify
theorem tpmguard_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tpmguard_kitMint st amt val = none := by
  simp [tpmguard_kitMint, hLock]

theorem tpmguard_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tpmguard_kitUnitCostWei) : tpmguard_kitMint st amt val = none := by
  unfold tpmguard_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem tpmguard_kit_zero_owner_rejected (st : ContractState) :
    tpmguard_kitAcceptOwner st 0 = none := by
  simp [tpmguard_kitAcceptOwner]
end LeanVerify
