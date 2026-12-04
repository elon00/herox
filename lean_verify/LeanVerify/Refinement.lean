import LeanVerify.Correctness
namespace LeanVerify
def heroxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (heroxMint heroxInit 2 (2 * heroxUnitCostWei)).isSome = true := by decide
example : heroxMint { heroxInit with locked := 2 } 1 heroxUnitCostWei = none := by decide
example : heroxAcceptOwner heroxInit 0 = none := by decide
end LeanVerify
