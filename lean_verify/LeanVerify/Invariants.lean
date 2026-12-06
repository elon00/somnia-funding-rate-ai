import LeanVerify.Transitions
namespace LeanVerify
def somnia_funding_rate_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_funding_rate_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
