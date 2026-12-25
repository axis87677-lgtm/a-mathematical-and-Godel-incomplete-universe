/-
  A Mathematical and Gödel-Incomplete Universe
  Object language · syntax only

  The English manuscript supplies the interpretation and the arguments.
  Lean stores expressions and sequents as data. Each "def" below names a
  piece of syntax. A sequent consists of a list of inputs and an output.

  Reading order
    I    Grammar
    II   The nine original labels and their combined conclusion
    III  The Physical Conclusion Predicate, §§0–9

  All references to Ω, T, h∗, Γ, H, C and the act r use the same symbols.
  For the full argument read FinalSequent at the end of the file.
-/

namespace PhysicalConclusion

-- I. Grammar -------------------------------------------------------------

-- Sentences written inside T. Box is the manuscript's □.
inductive SentenceT where
  | φ | ψ | G | bottom
  | neg (a : SentenceT)
  | imp (a b : SentenceT)
  | iff (a b : SentenceT)
  | box (a : SentenceT)

-- Names used in the outer language. H and C are constants.
inductive Subject where
  | x | H | C

inductive Config where
  | c | d

-- Each binder names a fixed variable with the indicated sort.
inductive Binder where
  | x     -- participant
  | s     -- admissible case
  | c | d -- configurations
  | w     -- word
  | h     -- history
  | φ | ψ -- sentences of T

-- The outer alphabet and formation rules.
inductive Formula where
  | neg (a : Formula)
  | conj (a b : Formula)
  | disj (a b : Formula)
  | imp (a b : Formula)
  | iff (a b : Formula)
  | every (v : Binder) (body : Formula)
  | someOf (v : Binder) (body : Formula)

  -- §0. The suffix S marks the case variable s.
  | Real (a : Subject)
  | CausesInS (a : Subject)
  | MeasurableInS (a : Subject)
  | InOmega (a : Subject)
  | DEqualsOmega

  -- §§2–3. Foundations and P1
  | PhysicalRole | PhysicalFinite | AgentReality
  | CausalCoverage | EffectiveRuns | ChurchTuring | Implementation
  | SharedProcesses | FaithfulCaseEncoding | Parts | Endpoints
  | JointQM | ArithmeticImplementations
  | MathematicalQM | ComputationalQM | NaturalQuantumOperations
  | ClosedMath | ClosedQuantum | UnitaryEvolution | ArithmeticOps

  -- §4. P2, the word w, and proof records
  | PhysicalQTM | FormalReality
  | FiniteAlphabet | FaithfulEncoding | FiniteInitialPresentation
  | FiniteProductionSchemes
  | RewritesToW (a : Config)
  | Step (a b : Config)
  | WEqualsEncoding (a : Config)
  | Reachable (a : Config)
  | DerivableEncoding (a : Config)
  | ProofState (a : Config) (p : SentenceT)
  | EffectiveAxiomGeneration | REAxioms | EffectiveSyntax | EffectiveRules
  | PhysicalProofRealisation

  -- §§5–7. History, deduction and proof coding
  | ClassicalTheory | CommonInterpretation | PreservesTruth
  | StandardProofCoding | DiagonalSubstitution
  | AxiomOfT (p : SentenceT)
  | HoldsAtH (p : SentenceT)
  | HoldsAtActual (p : SentenceT)
  | ProvesT (p : SentenceT)

  -- §8. C4, C5 and the remaining consciousness vocabulary
  | CarriesOutR (a : Subject) (p : SentenceT)
  | CapacityForR (a b : Subject)
  | Establishes (a : Subject) (p : SentenceT)
  | Mechanical (a : Subject)

structure Sequent where
  inputs : List Formula
  output : Formula

open Formula
open SentenceT (φ ψ G bottom box)

-- These local symbols construct syntax trees.
local prefix:75 "¬ₒ " => Formula.neg
local infixr:55 " ∧ₒ " => Formula.conj
local infixr:50 " ∨ₒ " => Formula.disj
local infixr:40 " ⇒ₒ " => Formula.imp
local infix:35 " ⇔ₒ " => Formula.iff

-- II. The original three groups ------------------------------------------

-- P1
def QMSatisfiesCTTCriteriaOfEffectiveMethod : Formula := EffectiveRuns
def QMIsMath : Formula := MathematicalQM
def QMIsComputational : Formula := ComputationalQM
def QuantumComputingOperationsAreNaturallyInstantiatedInReality : Formula :=
  NaturalQuantumOperations
def RealityIsUltimatelyAClosedQuantumSystem : Formula := ClosedQuantum
-- The original label refers to §3's arithmetic operations.
def RealityHasMinimumPeanoArithmeticStrength : Formula := ArithmeticOps

def P1 : Formula :=
  QMSatisfiesCTTCriteriaOfEffectiveMethod ∧ₒ
  QMIsMath ∧ₒ QMIsComputational ∧ₒ
  QuantumComputingOperationsAreNaturallyInstantiatedInReality ∧ₒ
  RealityIsUltimatelyAClosedQuantumSystem ∧ₒ
  RealityHasMinimumPeanoArithmeticStrength

-- P2
def QTMIsPhysicallyInstantiatedInRealityByConsequenceOfP1 : Formula :=
  PhysicalQTM
def RealityIsAFormalSystem : Formula := FormalReality

def P2 : Formula :=
  QTMIsPhysicallyInstantiatedInRealityByConsequenceOfP1 ∧ₒ
  RealityIsAFormalSystem

-- P3. ConT is a sentence inside T. ConsistentT is an outer formula.
def ConT : SentenceT := .neg (box bottom)

def ConsistentT : Formula :=
  ¬ₒ (someOf .φ (ProvesT φ ∧ₒ ProvesT (.neg φ)))

def G1IncompleteT : Formula :=
  someOf .φ (¬ₒ (ProvesT φ) ∧ₒ ¬ₒ (ProvesT (.neg φ)))

def G2IncompleteT : Formula := ¬ₒ (ProvesT ConT)

def RealityIsGodelianAsItMeetsItsRequirements : Formula :=
  ConsistentT ∧ₒ G1IncompleteT ∧ₒ G2IncompleteT

def P3 : Formula := RealityIsGodelianAsItMeetsItsRequirements

-- Original summary. Part III separately records the inputs to each stage.
def RealityIsAMathematicalComputationalGodelIncompleteSystem : Formula :=
  P1 ∧ₒ P2 ∧ₒ P3

def OriginalSequent : Sequent :=
  ⟨[QMSatisfiesCTTCriteriaOfEffectiveMethod,
    QMIsMath,
    QMIsComputational,
    QuantumComputingOperationsAreNaturallyInstantiatedInReality,
    RealityIsUltimatelyAClosedQuantumSystem,
    RealityHasMinimumPeanoArithmeticStrength,
    QTMIsPhysicallyInstantiatedInRealityByConsequenceOfP1,
    RealityIsAFormalSystem,
    RealityIsGodelianAsItMeetsItsRequirements],
   RealityIsAMathematicalComputationalGodelIncompleteSystem⟩

-- III. The Physical Conclusion Predicate ----------------------------------

-- §0. The same case s occurs on both sides of the conjunction in Meas.
def Cap (a : Subject) : Formula :=
  someOf .s (CausesInS a)

def Meas (a : Subject) : Formula :=
  someOf .s (CausesInS a ∧ₒ MeasurableInS a)

def Physical (a : Subject) : Formula :=
  Real a ∧ₒ Cap a ∧ₒ Meas a

def F1 : Formula := every .x (Real .x ⇒ₒ Cap .x)
def F2 : Formula := every .x (Real .x ∧ₒ Cap .x ⇒ₒ Meas .x)
def P0 : Formula := every .x (Real .x ⇒ₒ Physical .x)

def CausalSequent : Sequent := ⟨[F1, F2], P0⟩
def CausalEquivalence : Formula := P0 ⇔ₒ F1 ∧ₒ F2
def TotalityIdentity : Formula := P0 ⇔ₒ DEqualsOmega
def NegatedP0 : Formula :=
  (¬ₒ P0) ⇔ₒ someOf .x (Real .x ∧ₒ (¬ₒ (Cap .x) ∨ₒ ¬ₒ (Meas .x)))

-- §§2–3. The individual predicates are named as in the manuscript.
def Foundations : Formula :=
  P0 ∧ₒ PhysicalRole ∧ₒ PhysicalFinite ∧ₒ AgentReality

def P1in : Formula :=
  CausalCoverage ∧ₒ EffectiveRuns ∧ₒ ChurchTuring ∧ₒ Implementation ∧ₒ
  SharedProcesses ∧ₒ FaithfulCaseEncoding ∧ₒ Parts ∧ₒ Endpoints ∧ₒ
  JointQM ∧ₒ ArithmeticImplementations

def MathematicalTotality : Formula :=
  ClosedMath ∧ₒ ClosedQuantum ∧ₒ UnitaryEvolution ∧ₒ ArithmeticOps

def MathematicalSequent : Sequent :=
  ⟨[Foundations, P1in], MathematicalTotality⟩

-- §4. The step, the finite run and the proof record are distinct expressions.
def ExactTransitionMatch : Formula :=
  every .c (every .w
    (RewritesToW .c ⇔ₒ someOf .d (Step .c .d ∧ₒ WEqualsEncoding .d)))

def P2in : Formula :=
  FiniteAlphabet ∧ₒ FaithfulEncoding ∧ₒ FiniteInitialPresentation ∧ₒ
  FiniteProductionSchemes ∧ₒ ExactTransitionMatch

def ReachabilityMatch : Formula :=
  every .c (Reachable .c ⇔ₒ DerivableEncoding .c)

-- P2(Ω) in §1 denotes the physical formal-system predicate.
def P2Omega : Formula := RealityIsAFormalSystem
def ProductionSequent : Sequent := ⟨[P2in], P2Omega ∧ₒ ReachabilityMatch⟩

def EffectiveTheory : Formula :=
  REAxioms ∧ₒ EffectiveSyntax ∧ₒ EffectiveRules

def PhysProv (p : SentenceT) : Formula :=
  someOf .c (Reachable .c ∧ₒ ProofState .c p)

def ProofMatch : Formula :=
  every .φ (ProvesT φ ⇔ₒ PhysProv φ)

def RecordSound : Formula :=
  every .φ (PhysProv φ ⇒ₒ ProvesT φ)

def PhysicalTheory : Formula := P2Omega ∧ₒ ProofMatch

-- §5. One history h is shared across the entire collection Γ.
def Compatible : Formula :=
  someOf .h (every .φ (AxiomOfT φ ⇒ₒ HoldsAtH φ))

def NegatedCompatibility : Formula :=
  (¬ₒ Compatible) ⇔ₒ every .h (someOf .φ (AxiomOfT φ ∧ₒ ¬ₒ (HoldsAtH φ)))

def ActualWitness : Formula :=
  every .φ (AxiomOfT φ ⇒ₒ HoldsAtActual φ)

def SoundAtActual : Formula :=
  every .φ (ProvesT φ ⇒ₒ HoldsAtActual φ)

def NontrivialT : Formula := someOf .φ (¬ₒ (ProvesT φ))

def ConsistencySequent : Sequent :=
  ⟨[ActualWitness, ClassicalTheory, CommonInterpretation, PreservesTruth],
   Compatible ∧ₒ SoundAtActual ∧ₒ ConsistentT ∧ₒ NontrivialT⟩

-- §6. Inside ProvesT, .imp and .iff construct sentences of T.
def D1 : Formula :=
  every .φ (ProvesT φ ⇒ₒ ProvesT (box φ))

def D2 : Formula :=
  every .φ (ProvesT (.imp (box φ) (box (box φ))))

def D3 : Formula :=
  every .φ (every .ψ
    (ProvesT (.imp (box (.imp φ ψ)) (.imp (box φ) (box ψ)))))

def P3in : Formula :=
  EffectiveAxiomGeneration ∧ₒ EffectiveSyntax ∧ₒ EffectiveRules ∧ₒ
  PhysicalProofRealisation ∧ₒ ClassicalTheory ∧ₒ CommonInterpretation ∧ₒ
  PreservesTruth ∧ₒ StandardProofCoding ∧ₒ DiagonalSubstitution ∧ₒ
  D1 ∧ₒ D2 ∧ₒ D3

def FixedPoint : Formula := ProvesT (.iff G (.neg (box G)))
def G1Witness : Formula := ¬ₒ (ProvesT G) ∧ₒ ¬ₒ (ProvesT (.neg G))
def ConsistencyInTwoLanguages : Formula :=
  HoldsAtActual ConT ∧ₒ ¬ₒ (ProvesT ConT)

-- §7. Only the physical-record-to-T direction occurs in this transfer.
def Transfer : Formula :=
  every .φ (¬ₒ (ProvesT φ) ⇒ₒ ¬ₒ (PhysProv φ))

def PhysicalLimits : Formula :=
  ¬ₒ (someOf .φ (PhysProv φ ∧ₒ PhysProv (.neg φ))) ∧ₒ
  someOf .φ (¬ₒ (PhysProv φ) ∧ₒ ¬ₒ (PhysProv (.neg φ))) ∧ₒ
  ¬ₒ (PhysProv ConT)

def TransferSequent : Sequent := ⟨[RecordSound], Transfer⟩
def PhysicalLimitsSequent : Sequent := ⟨[P3, RecordSound], PhysicalLimits⟩

-- §§1–2 and 7. The universe conclusion and its inputs.
def DeltaOmega : Formula := Foundations ∧ₒ P1in ∧ₒ P2in ∧ₒ P3in

def ProofMatchSequent : Sequent := ⟨[DeltaOmega], ProofMatch⟩
def GodelSequent : Sequent :=
  ⟨[DeltaOmega], FixedPoint ∧ₒ G1Witness ∧ₒ ConsistencyInTwoLanguages ∧ₒ P3⟩

def KOmega : Formula :=
  MathematicalTotality ∧ₒ P2Omega ∧ₒ ProofMatch ∧ₒ
  EffectiveTheory ∧ₒ ConsistentT ∧ₒ NontrivialT ∧ₒ
  G1IncompleteT ∧ₒ G2IncompleteT ∧ₒ PhysicalLimits

def UniverseSequent : Sequent := ⟨[DeltaOmega], KOmega⟩

-- §8. C1–C3 record earlier results. Only C4–C6 occur in B.
def C1 : Formula := ConsistentT ∧ₒ G2IncompleteT
def C2 : Formula := HoldsAtActual ConT
def C3 : Formula := G2IncompleteT
def C4 : Formula := Real .H ∧ₒ CarriesOutR .H ConT
def C5 : Formula := Real .C ∧ₒ CapacityForR .C .H

def C6 : Formula :=
  every .φ (Mechanical .C ∧ₒ Establishes .C φ ⇒ₒ ProvesT φ)

def C7 : Formula := Physical .C

def B : Formula := C4 ∧ₒ C5 ∧ₒ C6

def ExternalToT (a : Subject) : Formula :=
  someOf .φ (Establishes a φ ∧ₒ ¬ₒ (ProvesT φ))

def ExternalityWitness : Formula := Establishes .C ConT ∧ₒ ¬ₒ (ProvesT ConT)
def PhysicalitySequent : Sequent := ⟨[P0, Real .C], C7⟩
def MechanicalSequent : Sequent :=
  ⟨[C3, Establishes .C ConT, C6], ¬ₒ (Mechanical .C)⟩

def KC : Formula :=
  InOmega .C ∧ₒ C7 ∧ₒ ExternalToT .C ∧ₒ ¬ₒ (Mechanical .C)

def ConsciousnessSequent : Sequent := ⟨[DeltaOmega, B], KC⟩

-- §9. The combined inference and the scope of P0.
def Conclusion : Formula := KOmega ∧ₒ KC
def GlobalConclusion : Formula := DEqualsOmega ∧ₒ Conclusion
def RealisesAll : Formula := DeltaOmega ∧ₒ B

def RemainingInputs : Formula :=
  PhysicalRole ∧ₒ PhysicalFinite ∧ₒ AgentReality ∧ₒ
  P1in ∧ₒ P2in ∧ₒ P3in ∧ₒ B

def InputEquivalence : Formula :=
  RealisesAll ⇔ₒ P0 ∧ₒ RemainingInputs

def CausalInputEquivalence : Formula :=
  RealisesAll ⇔ₒ F1 ∧ₒ F2 ∧ₒ RemainingInputs

def CombinedInference : Formula := RealisesAll ⇒ₒ Conclusion

def NegatedUniverse : Formula :=
  ¬ₒ KOmega ⇒ₒ ¬ₒ Foundations ∨ₒ ¬ₒ P1in ∨ₒ ¬ₒ P2in ∨ₒ ¬ₒ P3in

def NegatedConclusion : Formula :=
  ¬ₒ Conclusion ⇒ₒ ¬ₒ Foundations ∨ₒ ¬ₒ P1in ∨ₒ ¬ₒ P2in ∨ₒ ¬ₒ P3in ∨ₒ ¬ₒ B

def AfterP0 : Formula := P0 ⇒ₒ (RemainingInputs ⇒ₒ GlobalConclusion)
def Contrapositive : Formula := P0 ∧ₒ ¬ₒ GlobalConclusion ⇒ₒ ¬ₒ RemainingInputs
def ScopeOfP0 : Formula := RemainingInputs ⇒ₒ (GlobalConclusion ⇔ₒ P0)

def FinalSequent : Sequent :=
  ⟨[F1, F2, RemainingInputs], GlobalConclusion⟩

end PhysicalConclusion