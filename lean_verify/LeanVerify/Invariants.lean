import LeanVerify.Transitions
namespace LeanVerify
def evmcore_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= evmcore_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
