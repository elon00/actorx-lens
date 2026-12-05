import LeanVerify.Invariants
namespace LeanVerify
theorem actorx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : actorx_lensMint st amt val = none := by
  simp [actorx_lensMint, hLock]

theorem actorx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * actorx_lensUnitCostWei) : actorx_lensMint st amt val = none := by
  unfold actorx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem actorx_lens_zero_owner_rejected (st : ContractState) :
    actorx_lensAcceptOwner st 0 = none := by
  simp [actorx_lensAcceptOwner]
end LeanVerify
