import LeanVerify.Correctness
namespace LeanVerify
def foodsecurity_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (foodsecurity_aiExecute foodsecurity_aiInitNode 101 5 true).isSome = true := by decide
example : foodsecurity_aiExecute foodsecurity_aiInitNode 101 5 false = none := by decide
example : foodsecurity_aiExecute { foodsecurity_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
