import LeanVerify.Security
namespace LeanVerify
theorem enclavex_gate_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : enclavex_gateMint st amt val = some st') :
    st'.totalSupply <= enclavex_gateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold enclavex_gateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem enclavex_gate_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : enclavex_gateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold enclavex_gateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
