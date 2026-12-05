import LeanVerify.Invariants
namespace LeanVerify
theorem ledgerx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ledgerx_gateMint st amt val = none := by
  simp [ledgerx_gateMint, hLock]

theorem ledgerx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ledgerx_gateUnitCostWei) : ledgerx_gateMint st amt val = none := by
  unfold ledgerx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem ledgerx_gate_zero_owner_rejected (st : ContractState) :
    ledgerx_gateAcceptOwner st 0 = none := by
  simp [ledgerx_gateAcceptOwner]
end LeanVerify
