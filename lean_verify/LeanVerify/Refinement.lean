import LeanVerify.Correctness
namespace LeanVerify
def gluonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gluonMint gluonInit 2 (2 * gluonUnitCostWei)).isSome = true := by decide
example : gluonMint { gluonInit with locked := 2 } 1 gluonUnitCostWei = none := by decide
example : gluonAcceptOwner gluonInit 0 = none := by decide
end LeanVerify
