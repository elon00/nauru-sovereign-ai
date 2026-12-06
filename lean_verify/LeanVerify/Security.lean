import LeanVerify.Invariants
namespace LeanVerify
theorem nauru_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : nauru_sovereign_aiExecute st n c sig = none := by
  simp [nauru_sovereign_aiExecute, hP]

theorem nauru_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    nauru_sovereign_aiExecute st n c false = none := by
  simp [nauru_sovereign_aiExecute]

theorem nauru_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : nauru_sovereign_aiExecute st n c sig = none := by
  unfold nauru_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
