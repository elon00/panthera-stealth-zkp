import LeanVerify.Correctness
namespace LeanVerify
def panthera_stealth_zkpInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (panthera_stealth_zkpMint panthera_stealth_zkpInit 2 (2 * panthera_stealth_zkpUnitCostWei)).isSome = true := by decide
example : panthera_stealth_zkpMint { panthera_stealth_zkpInit with locked := 2 } 1 panthera_stealth_zkpUnitCostWei = none := by decide
example : panthera_stealth_zkpAcceptOwner panthera_stealth_zkpInit 0 = none := by decide
end LeanVerify
