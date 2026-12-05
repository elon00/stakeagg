import LeanVerify.Transitions
namespace LeanVerify
def stakeaggSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stakeaggMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
