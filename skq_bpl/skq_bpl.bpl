⍝ Scientific Toolkit for Quantum Computing in native BasedPL (BPL).

constants ← •load "./constants.bpl"
utils ← •load "./utils.bpl"
base ← •load "./base.bpl"
gates_base ← •load "./gates_base.bpl"
gates_qubit ← •load "./gates_qubit.bpl"
quantum_info ← •load "./quantum_info.bpl"
channels ← •load "./channels.bpl"
circuits ← •load "./circuits.bpl"

⍝ Physical constants
[PLANCK_CONSTANT: REDUCED_PLANCK_CONSTANT: BOLTZMANN_CONSTANT: SPEED_OF_LIGHT: ELECTRON_CHARGE: PERMEABILITY_OF_FREE_SPACE: PERMITTIVITY_OF_FREE_SPACE: ℏ: k_B:] ← constants

⍝ Core base operators
[Operator: HermitianOperator:] ← base

⍝ Utilities & Unicode quantum math symbols
[†: ℂ: ℝ: ℑ: ∠: ℙ: ℓ: 𝕀: 𝔻: τ: ‖: ≈: check_quantum_state_array: to_bitstring: measure_state: matrix_heatmap: bloch_coords: bloch: draw_circuit:] ← utils

⍝ Base & global phase gates
[BaseGate: GlobalPhase: Identity: QuarterPhase: HalfPhase: ThreeQuarterPhase: FullPhase:] ← gates_base

⍝ Qubit gates
[SINGLE_QUBIT_PAULI_MATRICES: TWO_QUBIT_PAULI_MATRICES: SINGLE_QUBIT_CLIFFORD_MATRICES: TWO_QUBIT_CLIFFORD_MATRICES: QubitGate: CustomQubitGate: I: X: Y: Z: H: Phase: T: S: RX: RY: RZ: R: U_3: Measure: CX: CY: CZ: CH: SWAP: CPhase: CS: CT: CSwap: CCX: CCY: CCZ: CU: MCU: MCX: MCY: MCZ: CR: SymmetricECR: AsymmetricECR: DeutschOracle: DeutschJozsaOracle: PhaseOracle: GroverDiffusion: QFT: from_qasm:] ← gates_qubit

⍝ Quantum info
[Statevector: ZeroState: OneState: PlusState: MinusState: PhiPlusState: PhiMinusState: PsiPlusState: PsiMinusState: GHZState: WState: DensityMatrix: from_probabilities: GibbsState: Hamiltonian: IsingHamiltonian: HeisenbergHamiltonian: HadamardMatrix: generate_hadamard_matrix:] ← quantum_info

⍝ Channels & superoperators
[SuperOperator: QuantumChannel: QubitResetChannel: DepolarizingChannel: PauliNoiseChannel: CompletelyDephasingChannel: AmplitudeDampingChannel: PhaseFlipChannel:] ← channels

⍝ Circuits, polymorphic tensor/apply, & algorithms
[Concat: tensor: ⨂: ·: Circuit: convert_to_qasm: BellStates: GHZStates: WStateCircuit: Grover: Deutsch: DeutschJozsa:] ← circuits
