import LeanVerify.Invariants
namespace LeanVerify
theorem nanopay_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nanopay_lensMint st amt val = none := by
  simp [nanopay_lensMint, hLock]

theorem nanopay_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nanopay_lensUnitCostWei) : nanopay_lensMint st amt val = none := by
  unfold nanopay_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem nanopay_lens_zero_owner_rejected (st : ContractState) :
    nanopay_lensAcceptOwner st 0 = none := by
  simp [nanopay_lensAcceptOwner]
end LeanVerify
