import LeanVerify.Invariants
namespace LeanVerify
theorem fiji_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : fiji_sovereign_aiExecute st n c sig = none := by
  simp [fiji_sovereign_aiExecute, hP]

theorem fiji_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    fiji_sovereign_aiExecute st n c false = none := by
  simp [fiji_sovereign_aiExecute]

theorem fiji_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : fiji_sovereign_aiExecute st n c sig = none := by
  unfold fiji_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
