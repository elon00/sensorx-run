import LeanVerify.Transitions
namespace LeanVerify
def sensorx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sensorx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
