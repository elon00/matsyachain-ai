import LeanVerify.Invariants
namespace LeanVerify
theorem matsyachain_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : matsyachain_aiExecute st n c sig = none := by
  simp [matsyachain_aiExecute, hP]

theorem matsyachain_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    matsyachain_aiExecute st n c false = none := by
  simp [matsyachain_aiExecute]

theorem matsyachain_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : matsyachain_aiExecute st n c sig = none := by
  unfold matsyachain_aiExecute
  rw [hSeen]
  simp
end LeanVerify
