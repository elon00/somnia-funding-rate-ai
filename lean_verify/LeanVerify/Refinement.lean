import LeanVerify.Correctness
namespace LeanVerify
def somnia_funding_rate_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_funding_rate_aiMint somnia_funding_rate_aiInit 2 (2 * somnia_funding_rate_aiUnitCostWei)).isSome = true := by decide
example : somnia_funding_rate_aiMint { somnia_funding_rate_aiInit with locked := 2 } 1 somnia_funding_rate_aiUnitCostWei = none := by decide
example : somnia_funding_rate_aiAcceptOwner somnia_funding_rate_aiInit 0 = none := by decide
end LeanVerify
