-- Grounded in evmcore-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def evmcore_gateUnitCostWei : Nat := 100000
def evmcore_gateMaxCap : Nat := 10000
def evmcore_gateDecimals : Nat := 18
inductive EvmcoreGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
