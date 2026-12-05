import LeanVerify.Transitions
namespace LeanVerify
def ledgerx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ledgerx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
