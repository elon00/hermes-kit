import LeanVerify.Invariants
namespace LeanVerify
theorem hermes_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hermes_kitMint st amt val = none := by
  simp [hermes_kitMint, hLock]

theorem hermes_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hermes_kitUnitCostWei) : hermes_kitMint st amt val = none := by
  unfold hermes_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem hermes_kit_zero_owner_rejected (st : ContractState) :
    hermes_kitAcceptOwner st 0 = none := by
  simp [hermes_kitAcceptOwner]
end LeanVerify
