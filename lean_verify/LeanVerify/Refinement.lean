import LeanVerify.Correctness
namespace LeanVerify
def braidInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (braidMint braidInit 2 (2 * braidUnitCostWei)).isSome = true := by decide
example : braidMint { braidInit with locked := 2 } 1 braidUnitCostWei = none := by decide
example : braidAcceptOwner braidInit 0 = none := by decide
end LeanVerify
