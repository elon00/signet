import LeanVerify.Correctness
namespace LeanVerify
def signetInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (signetMint signetInit 2 (2 * signetUnitCostWei)).isSome = true := by decide
example : signetMint { signetInit with locked := 2 } 1 signetUnitCostWei = none := by decide
example : signetAcceptOwner signetInit 0 = none := by decide
end LeanVerify
