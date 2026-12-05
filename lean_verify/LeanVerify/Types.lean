-- Grounded in foodsecurity-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def foodsecurity_aiQuotaCap : Nat := 10000
def foodsecurity_aiEpochUnit : Nat := 100000
inductive FoodsecurityAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
