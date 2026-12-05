import LeanVerify.Correctness
namespace LeanVerify
def hermes_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hermes_kitMint hermes_kitInit 2 (2 * hermes_kitUnitCostWei)).isSome = true := by decide
example : hermes_kitMint { hermes_kitInit with locked := 2 } 1 hermes_kitUnitCostWei = none := by decide
example : hermes_kitAcceptOwner hermes_kitInit 0 = none := by decide
end LeanVerify
