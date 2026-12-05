import LeanVerify.Invariants
namespace LeanVerify
theorem enclavex_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : enclavex_gateMint st amt val = none := by
  simp [enclavex_gateMint, hLock]

theorem enclavex_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * enclavex_gateUnitCostWei) : enclavex_gateMint st amt val = none := by
  unfold enclavex_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem enclavex_gate_zero_owner_rejected (st : ContractState) :
    enclavex_gateAcceptOwner st 0 = none := by
  simp [enclavex_gateAcceptOwner]
end LeanVerify
