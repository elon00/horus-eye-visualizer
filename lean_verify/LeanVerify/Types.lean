-- Grounded in horus-eye-visualizer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def horus_eye_visualizerUnitCostWei : Nat := 100000
def horus_eye_visualizerMaxCap : Nat := 10000
def horus_eye_visualizerDecimals : Nat := 18
inductive HorusEyeVisualizerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
