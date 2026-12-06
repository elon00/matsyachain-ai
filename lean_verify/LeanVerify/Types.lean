-- Grounded in matsyachain-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def matsyachain_aiQuotaCap : Nat := 10000
def matsyachain_aiEpochUnit : Nat := 100000
inductive MatsyachainAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
