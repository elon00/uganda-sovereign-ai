import LeanVerify.Invariants
namespace LeanVerify
theorem uganda_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : uganda_sovereign_aiExecute st n c sig = none := by
  simp [uganda_sovereign_aiExecute, hP]

theorem uganda_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    uganda_sovereign_aiExecute st n c false = none := by
  simp [uganda_sovereign_aiExecute]

theorem uganda_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : uganda_sovereign_aiExecute st n c sig = none := by
  unfold uganda_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
