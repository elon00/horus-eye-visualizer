import LeanVerify.Correctness
namespace LeanVerify
def horus_eye_visualizerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (horus_eye_visualizerMint horus_eye_visualizerInit 2 (2 * horus_eye_visualizerUnitCostWei)).isSome = true := by decide
example : horus_eye_visualizerMint { horus_eye_visualizerInit with locked := 2 } 1 horus_eye_visualizerUnitCostWei = none := by decide
example : horus_eye_visualizerAcceptOwner horus_eye_visualizerInit 0 = none := by decide
end LeanVerify
