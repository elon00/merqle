import LeanVerify.Invariants
namespace LeanVerify
theorem merqle_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : merqleMint st amt val = none := by
  simp [merqleMint, hLock]

theorem merqle_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * merqleUnitCostWei) : merqleMint st amt val = none := by
  unfold merqleMint
  simp [Nat.not_le_of_lt hUnder]

theorem merqle_zero_owner_rejected (st : ContractState) :
    merqleAcceptOwner st 0 = none := by
  simp [merqleAcceptOwner]
end LeanVerify
