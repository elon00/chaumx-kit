import LeanVerify.Correctness
namespace LeanVerify
def chaumx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chaumx_kitMint chaumx_kitInit 2 (2 * chaumx_kitUnitCostWei)).isSome = true := by decide
example : chaumx_kitMint { chaumx_kitInit with locked := 2 } 1 chaumx_kitUnitCostWei = none := by decide
example : chaumx_kitAcceptOwner chaumx_kitInit 0 = none := by decide
end LeanVerify
