import LeanVerify.Invariants
namespace LeanVerify
theorem yieldr_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : yieldr_lensMint st amt val = none := by
  simp [yieldr_lensMint, hLock]

theorem yieldr_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * yieldr_lensUnitCostWei) : yieldr_lensMint st amt val = none := by
  unfold yieldr_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem yieldr_lens_zero_owner_rejected (st : ContractState) :
    yieldr_lensAcceptOwner st 0 = none := by
  simp [yieldr_lensAcceptOwner]
end LeanVerify
