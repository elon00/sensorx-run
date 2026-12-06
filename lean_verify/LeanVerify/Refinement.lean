import LeanVerify.Correctness
namespace LeanVerify
def sensorx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sensorx_runMint sensorx_runInit 2 (2 * sensorx_runUnitCostWei)).isSome = true := by decide
example : sensorx_runMint { sensorx_runInit with locked := 2 } 1 sensorx_runUnitCostWei = none := by decide
example : sensorx_runAcceptOwner sensorx_runInit 0 = none := by decide
end LeanVerify
