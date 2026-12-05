import LeanVerify.Invariants
namespace LeanVerify
theorem arbiter_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : arbiter_runMint st amt val = none := by
  simp [arbiter_runMint, hLock]

theorem arbiter_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * arbiter_runUnitCostWei) : arbiter_runMint st amt val = none := by
  unfold arbiter_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem arbiter_run_zero_owner_rejected (st : ContractState) :
    arbiter_runAcceptOwner st 0 = none := by
  simp [arbiter_runAcceptOwner]
end LeanVerify
