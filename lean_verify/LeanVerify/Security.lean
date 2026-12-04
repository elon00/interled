import LeanVerify.Invariants
namespace LeanVerify
theorem interled_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : interledMint st amt val = none := by
  simp [interledMint, hLock]

theorem interled_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * interledUnitCostWei) : interledMint st amt val = none := by
  unfold interledMint
  simp [Nat.not_le_of_lt hUnder]

theorem interled_zero_owner_rejected (st : ContractState) :
    interledAcceptOwner st 0 = none := by
  simp [interledAcceptOwner]
end LeanVerify
