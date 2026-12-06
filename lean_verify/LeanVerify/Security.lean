import LeanVerify.Invariants
namespace LeanVerify
theorem tbillx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tbillx_lensMint st amt val = none := by
  simp [tbillx_lensMint, hLock]

theorem tbillx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tbillx_lensUnitCostWei) : tbillx_lensMint st amt val = none := by
  unfold tbillx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem tbillx_lens_zero_owner_rejected (st : ContractState) :
    tbillx_lensAcceptOwner st 0 = none := by
  simp [tbillx_lensAcceptOwner]
end LeanVerify
