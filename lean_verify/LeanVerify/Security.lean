import LeanVerify.Invariants
namespace LeanVerify
theorem psittacus_voice_nlp_bridge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : psittacus_voice_nlp_bridgeMint st amt val = none := by
  simp [psittacus_voice_nlp_bridgeMint, hLock]

theorem psittacus_voice_nlp_bridge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * psittacus_voice_nlp_bridgeUnitCostWei) : psittacus_voice_nlp_bridgeMint st amt val = none := by
  unfold psittacus_voice_nlp_bridgeMint
  simp [Nat.not_le_of_lt hUnder]

theorem psittacus_voice_nlp_bridge_zero_owner_rejected (st : ContractState) :
    psittacus_voice_nlp_bridgeAcceptOwner st 0 = none := by
  simp [psittacus_voice_nlp_bridgeAcceptOwner]
end LeanVerify
