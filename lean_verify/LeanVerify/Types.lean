-- Grounded in qmoosa-crosschain-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_crosschain_engineUnitCostWei : Nat := 100000
def qmoosa_crosschain_engineMaxCap : Nat := 10000
def qmoosa_crosschain_engineDecimals : Nat := 18
inductive QmoosaCrosschainEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
