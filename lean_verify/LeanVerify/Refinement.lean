import LeanVerify.Correctness
namespace LeanVerify
def interledInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (interledMint interledInit 2 (2 * interledUnitCostWei)).isSome = true := by decide
example : interledMint { interledInit with locked := 2 } 1 interledUnitCostWei = none := by decide
example : interledAcceptOwner interledInit 0 = none := by decide
end LeanVerify
