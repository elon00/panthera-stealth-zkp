-- Grounded in panthera-stealth-zkp (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def panthera_stealth_zkpUnitCostWei : Nat := 100000
def panthera_stealth_zkpMaxCap : Nat := 10000
def panthera_stealth_zkpDecimals : Nat := 18
inductive PantheraStealthZkpErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
