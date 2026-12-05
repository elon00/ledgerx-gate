import LeanVerify.Correctness
namespace LeanVerify
def ledgerx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ledgerx_gateMint ledgerx_gateInit 2 (2 * ledgerx_gateUnitCostWei)).isSome = true := by decide
example : ledgerx_gateMint { ledgerx_gateInit with locked := 2 } 1 ledgerx_gateUnitCostWei = none := by decide
example : ledgerx_gateAcceptOwner ledgerx_gateInit 0 = none := by decide
end LeanVerify
