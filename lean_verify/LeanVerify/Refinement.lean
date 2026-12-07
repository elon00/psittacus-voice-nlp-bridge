import LeanVerify.Correctness
namespace LeanVerify
def psittacus_voice_nlp_bridgeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (psittacus_voice_nlp_bridgeMint psittacus_voice_nlp_bridgeInit 2 (2 * psittacus_voice_nlp_bridgeUnitCostWei)).isSome = true := by decide
example : psittacus_voice_nlp_bridgeMint { psittacus_voice_nlp_bridgeInit with locked := 2 } 1 psittacus_voice_nlp_bridgeUnitCostWei = none := by decide
example : psittacus_voice_nlp_bridgeAcceptOwner psittacus_voice_nlp_bridgeInit 0 = none := by decide
end LeanVerify
