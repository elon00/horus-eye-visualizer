import LeanVerify.Security
namespace LeanVerify
theorem horus_eye_visualizer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : horus_eye_visualizerMint st amt val = some st') :
    st'.totalSupply <= horus_eye_visualizerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold horus_eye_visualizerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem horus_eye_visualizer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : horus_eye_visualizerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold horus_eye_visualizerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
