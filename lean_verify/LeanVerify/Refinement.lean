import LeanVerify.Correctness
namespace LeanVerify
def tpmguard_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tpmguard_kitMint tpmguard_kitInit 2 (2 * tpmguard_kitUnitCostWei)).isSome = true := by decide
example : tpmguard_kitMint { tpmguard_kitInit with locked := 2 } 1 tpmguard_kitUnitCostWei = none := by decide
example : tpmguard_kitAcceptOwner tpmguard_kitInit 0 = none := by decide
end LeanVerify
