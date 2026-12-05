import LeanVerify.Invariants
namespace LeanVerify
theorem foodsecurity_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : foodsecurity_aiExecute st n c sig = none := by
  simp [foodsecurity_aiExecute, hP]

theorem foodsecurity_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    foodsecurity_aiExecute st n c false = none := by
  simp [foodsecurity_aiExecute]

theorem foodsecurity_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : foodsecurity_aiExecute st n c sig = none := by
  unfold foodsecurity_aiExecute
  rw [hSeen]
  simp
end LeanVerify
