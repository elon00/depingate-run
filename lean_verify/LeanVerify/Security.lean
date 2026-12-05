import LeanVerify.Invariants
namespace LeanVerify
theorem depingate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : depingate_runMint st amt val = none := by
  simp [depingate_runMint, hLock]

theorem depingate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * depingate_runUnitCostWei) : depingate_runMint st amt val = none := by
  unfold depingate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem depingate_run_zero_owner_rejected (st : ContractState) :
    depingate_runAcceptOwner st 0 = none := by
  simp [depingate_runAcceptOwner]
end LeanVerify
