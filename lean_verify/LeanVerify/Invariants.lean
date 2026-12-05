import LeanVerify.Transitions
namespace LeanVerify
def batcher_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= batcher_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
