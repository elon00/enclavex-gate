import LeanVerify.Transitions
namespace LeanVerify
def enclavex_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= enclavex_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
