import LeanVerify.Invariants
namespace LeanVerify
theorem veribuild_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veribuild_lensMint st amt val = none := by
  simp [veribuild_lensMint, hLock]

theorem veribuild_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veribuild_lensUnitCostWei) : veribuild_lensMint st amt val = none := by
  unfold veribuild_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem veribuild_lens_zero_owner_rejected (st : ContractState) :
    veribuild_lensAcceptOwner st 0 = none := by
  simp [veribuild_lensAcceptOwner]
end LeanVerify
