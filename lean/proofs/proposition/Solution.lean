-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.MeasurementGeometry.WStateBellMeasurementOptimum

open D5.S3.Quantum.FiniteDimensional
open D5.S3.Quantum.QuantumChannels.SicKFidelity.SicKFidelityPauliWeight (pauli1)
open D5.S3.Quantum.MeasurementGeometry.WStateBellMeasurementOptimum (claim lambda result tau)

private theorem wStateBsmPauli_eq (i : Fin 3) :
    wStateBsmPauli i = pauli1 (Fin.succ i) := by
  fin_cases i <;> apply Matrix.ext <;> intro row col <;>
    fin_cases row <;> fin_cases col <;>
    norm_num [wStateBsmPauli, pauli1, qubitX, qubitZ]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, wStateBsmLambda, wStateBsmTau, wStateBsmPauli_eq,
    claim, lambda, tau] using result
