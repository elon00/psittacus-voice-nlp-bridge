import LeanVerify.Transitions
namespace LeanVerify
def psittacus_voice_nlp_bridgeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= psittacus_voice_nlp_bridgeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
