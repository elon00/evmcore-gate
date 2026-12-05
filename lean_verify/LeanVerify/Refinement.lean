import LeanVerify.Correctness
namespace LeanVerify
def evmcore_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (evmcore_gateMint evmcore_gateInit 2 (2 * evmcore_gateUnitCostWei)).isSome = true := by decide
example : evmcore_gateMint { evmcore_gateInit with locked := 2 } 1 evmcore_gateUnitCostWei = none := by decide
example : evmcore_gateAcceptOwner evmcore_gateInit 0 = none := by decide
end LeanVerify
