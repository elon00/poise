import LeanVerify.Invariants
namespace LeanVerify
theorem poise_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : poiseMint st amt val = none := by
  simp [poiseMint, hLock]

theorem poise_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * poiseUnitCostWei) : poiseMint st amt val = none := by
  unfold poiseMint
  simp [Nat.not_le_of_lt hUnder]

theorem poise_zero_owner_rejected (st : ContractState) :
    poiseAcceptOwner st 0 = none := by
  simp [poiseAcceptOwner]
end LeanVerify
