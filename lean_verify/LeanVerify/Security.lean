import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_funding_rate_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_funding_rate_aiMint st amt val = none := by
  simp [somnia_funding_rate_aiMint, hLock]

theorem somnia_funding_rate_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_funding_rate_aiUnitCostWei) : somnia_funding_rate_aiMint st amt val = none := by
  unfold somnia_funding_rate_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_funding_rate_ai_zero_owner_rejected (st : ContractState) :
    somnia_funding_rate_aiAcceptOwner st 0 = none := by
  simp [somnia_funding_rate_aiAcceptOwner]
end LeanVerify
