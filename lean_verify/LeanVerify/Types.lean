-- Grounded in ledgerx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ledgerx_gateUnitCostWei : Nat := 100000
def ledgerx_gateMaxCap : Nat := 10000
def ledgerx_gateDecimals : Nat := 18
inductive LedgerxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
