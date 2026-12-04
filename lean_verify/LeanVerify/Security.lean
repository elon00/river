import LeanVerify.Invariants
namespace LeanVerify
theorem river_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : riverMint st amt val = none := by
  simp [riverMint, hLock]

theorem river_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * riverUnitCostWei) : riverMint st amt val = none := by
  unfold riverMint
  simp [Nat.not_le_of_lt hUnder]

theorem river_zero_owner_rejected (st : ContractState) :
    riverAcceptOwner st 0 = none := by
  simp [riverAcceptOwner]
end LeanVerify
