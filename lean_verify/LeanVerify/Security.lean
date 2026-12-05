import LeanVerify.Invariants
namespace LeanVerify
theorem evmcore_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : evmcore_gateMint st amt val = none := by
  simp [evmcore_gateMint, hLock]

theorem evmcore_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * evmcore_gateUnitCostWei) : evmcore_gateMint st amt val = none := by
  unfold evmcore_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem evmcore_gate_zero_owner_rejected (st : ContractState) :
    evmcore_gateAcceptOwner st 0 = none := by
  simp [evmcore_gateAcceptOwner]
end LeanVerify
