-- Grounded in somnia-funding-rate-ai (contracts/SOMFUNDProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_funding_rate_aiUnitCostWei : Nat := 100000
def somnia_funding_rate_aiMaxCap : Nat := 10000
def somnia_funding_rate_aiDecimals : Nat := 9
inductive SomniaFundingRateAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
