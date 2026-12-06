-- Grounded in sensorx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sensorx_runUnitCostWei : Nat := 100000
def sensorx_runMaxCap : Nat := 10000
def sensorx_runDecimals : Nat := 18
inductive SensorxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
