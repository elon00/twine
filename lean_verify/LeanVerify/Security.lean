import LeanVerify.Invariants
namespace LeanVerify
theorem twine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : twineMint st amt val = none := by
  simp [twineMint, hLock]

theorem twine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * twineUnitCostWei) : twineMint st amt val = none := by
  unfold twineMint
  simp [Nat.not_le_of_lt hUnder]

theorem twine_zero_owner_rejected (st : ContractState) :
    twineAcceptOwner st 0 = none := by
  simp [twineAcceptOwner]
end LeanVerify
