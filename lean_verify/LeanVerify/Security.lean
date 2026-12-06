import LeanVerify.Invariants
namespace LeanVerify
theorem panthera_stealth_zkp_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : panthera_stealth_zkpMint st amt val = none := by
  simp [panthera_stealth_zkpMint, hLock]

theorem panthera_stealth_zkp_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * panthera_stealth_zkpUnitCostWei) : panthera_stealth_zkpMint st amt val = none := by
  unfold panthera_stealth_zkpMint
  simp [Nat.not_le_of_lt hUnder]

theorem panthera_stealth_zkp_zero_owner_rejected (st : ContractState) :
    panthera_stealth_zkpAcceptOwner st 0 = none := by
  simp [panthera_stealth_zkpAcceptOwner]
end LeanVerify
