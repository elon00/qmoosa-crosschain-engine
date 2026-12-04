import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_crosschain_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_crosschain_engineMint qmoosa_crosschain_engineInit 2 (2 * qmoosa_crosschain_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_crosschain_engineMint { qmoosa_crosschain_engineInit with locked := 2 } 1 qmoosa_crosschain_engineUnitCostWei = none := by decide
example : qmoosa_crosschain_engineAcceptOwner qmoosa_crosschain_engineInit 0 = none := by decide
end LeanVerify
