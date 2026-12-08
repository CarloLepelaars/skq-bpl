⍝ Top-level entry point for `•load "skq-bpl/skq_bpl.bpl"` or `•load "skq_bpl.bpl"`.

_m ← •load "./skq_bpl/skq_bpl.bpl"

[constants: base: utils: gates_base: gates_qubit: gates_qudit: quantum_info: channels: circuits:] ← _m
[PLANCK_CONSTANT: REDUCED_PLANCK_CONSTANT: BOLTZMANN_CONSTANT: SPEED_OF_LIGHT: ELECTRON_CHARGE: PERMEABILITY_OF_FREE_SPACE: PERMITTIVITY_OF_FREE_SPACE:] ← _m
[Operator: HermitianOperator:] ← _m
[check_quantum_state_array: to_bitstring: measure_state: matrix_heatmap: bloch_coords: bloch:] ← _m
[BaseGate: GlobalPhase: Identity: QuarterPhase: HalfPhase: ThreeQuarterPhase: FullPhase:] ← _m
[SINGLE_QUBIT_PAULI_MATRICES: TWO_QUBIT_PAULI_MATRICES: SINGLE_QUBIT_CLIFFORD_MATRICES: TWO_QUBIT_CLIFFORD_MATRICES: QubitGate: CustomQubitGate: I: X: Y: Z: H: Phase: T: S: RX: RY: RZ: R: U_3: Measure: CX: CY: CZ: CH: SWAP: CPhase: CS: CT: CSwap: CCX: CCY: CCZ: CU: MCU: MCX: MCY: MCZ: CR: SymmetricECR: AsymmetricECR: DeutschOracle: DeutschJozsaOracle: PhaseOracle: GroverDiffusion: QFT: from_qasm:] ← _m
[QutritGate: QutritI: QutritX: QutritY: QutritZ: QutritH: QutritT: QutritR: QutritPhase: QutritS: QutritMI: QutritCXA: QutritCXB: QutritCXC: QutritSWAP: QuquartGate: QuquartI: QuquartX: QuquartZ: QuquartH: QuquartT: QupentGate: QupentI: QupentX: QupentZ: QupentH: QupentT:] ← _m
[Statevector: ZeroState: OneState: PlusState: MinusState: PhiPlusState: PhiMinusState: PsiPlusState: PsiMinusState: GHZState: WState: DensityMatrix: from_probabilities: GibbsState: Hamiltonian: IsingHamiltonian: HeisenbergHamiltonian: HadamardMatrix: generate_hadamard_matrix:] ← _m
[SuperOperator: QuantumChannel: QubitResetChannel: DepolarizingChannel: PauliNoiseChannel: CompletelyDephasingChannel: AmplitudeDampingChannel: PhaseFlipChannel:] ← _m
[Concat: Circuit: convert_to_qasm: convert_to_matrix: BellStates: GHZStates: WStateCircuit: Grover: Deutsch: DeutschJozsa:] ← _m
