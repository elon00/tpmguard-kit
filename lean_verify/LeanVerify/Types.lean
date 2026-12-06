-- Grounded in tpmguard-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tpmguard_kitUnitCostWei : Nat := 100000
def tpmguard_kitMaxCap : Nat := 10000
def tpmguard_kitDecimals : Nat := 18
inductive TpmguardKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
