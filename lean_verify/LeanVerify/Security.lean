import LeanVerify.Invariants
namespace LeanVerify
theorem horus_eye_visualizer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : horus_eye_visualizerMint st amt val = none := by
  simp [horus_eye_visualizerMint, hLock]

theorem horus_eye_visualizer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * horus_eye_visualizerUnitCostWei) : horus_eye_visualizerMint st amt val = none := by
  unfold horus_eye_visualizerMint
  simp [Nat.not_le_of_lt hUnder]

theorem horus_eye_visualizer_zero_owner_rejected (st : ContractState) :
    horus_eye_visualizerAcceptOwner st 0 = none := by
  simp [horus_eye_visualizerAcceptOwner]
end LeanVerify
