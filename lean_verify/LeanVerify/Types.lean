-- Grounded in quantum-ppts (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def quantum_pptsUnitCostWei : Nat := 100000
def quantum_pptsMaxCap : Nat := 10000
def quantum_pptsDecimals : Nat := 18
inductive QuantumPptsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
