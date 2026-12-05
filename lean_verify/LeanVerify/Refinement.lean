import LeanVerify.Correctness
namespace LeanVerify
def enclavex_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (enclavex_gateMint enclavex_gateInit 2 (2 * enclavex_gateUnitCostWei)).isSome = true := by decide
example : enclavex_gateMint { enclavex_gateInit with locked := 2 } 1 enclavex_gateUnitCostWei = none := by decide
example : enclavex_gateAcceptOwner enclavex_gateInit 0 = none := by decide
end LeanVerify
