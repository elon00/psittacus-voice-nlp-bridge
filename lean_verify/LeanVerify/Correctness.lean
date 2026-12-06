import LeanVerify.Security
namespace LeanVerify
theorem psittacus_voice_nlp_bridge_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : psittacus_voice_nlp_bridgeMint st amt val = some st') :
    st'.totalSupply <= psittacus_voice_nlp_bridgeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold psittacus_voice_nlp_bridgeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem psittacus_voice_nlp_bridge_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : psittacus_voice_nlp_bridgeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold psittacus_voice_nlp_bridgeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
