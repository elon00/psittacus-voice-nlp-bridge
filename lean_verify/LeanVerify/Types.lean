-- Grounded in psittacus-voice-nlp-bridge (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def psittacus_voice_nlp_bridgeUnitCostWei : Nat := 100000
def psittacus_voice_nlp_bridgeMaxCap : Nat := 10000
def psittacus_voice_nlp_bridgeDecimals : Nat := 18
inductive PsittacusVoiceNlpBridgeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
