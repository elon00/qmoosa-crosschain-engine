import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_crosschain_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_crosschain_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
