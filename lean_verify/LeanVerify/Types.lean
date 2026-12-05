-- Grounded in enclavex-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def enclavex_gateUnitCostWei : Nat := 100000
def enclavex_gateMaxCap : Nat := 10000
def enclavex_gateDecimals : Nat := 18
inductive EnclavexGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
