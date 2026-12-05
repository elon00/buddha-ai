-- Grounded in buddha-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def buddha_aiUnitCostWei : Nat := 1
def buddha_aiMaxCap : Nat := 10000
def buddha_aiDecimals : Nat := 9
inductive BuddhaAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
