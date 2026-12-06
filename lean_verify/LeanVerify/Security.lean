import LeanVerify.Invariants
namespace LeanVerify
theorem sensorx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sensorx_runMint st amt val = none := by
  simp [sensorx_runMint, hLock]

theorem sensorx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sensorx_runUnitCostWei) : sensorx_runMint st amt val = none := by
  unfold sensorx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem sensorx_run_zero_owner_rejected (st : ContractState) :
    sensorx_runAcceptOwner st 0 = none := by
  simp [sensorx_runAcceptOwner]
end LeanVerify
