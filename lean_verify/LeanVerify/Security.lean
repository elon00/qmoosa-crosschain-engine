import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_crosschain_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_crosschain_engineMint st amt val = none := by
  simp [qmoosa_crosschain_engineMint, hLock]

theorem qmoosa_crosschain_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_crosschain_engineUnitCostWei) : qmoosa_crosschain_engineMint st amt val = none := by
  unfold qmoosa_crosschain_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_crosschain_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_crosschain_engineAcceptOwner st 0 = none := by
  simp [qmoosa_crosschain_engineAcceptOwner]
end LeanVerify
