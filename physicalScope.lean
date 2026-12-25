/-
  P0 and the scope of the Physical Conclusion Predicate

  Standalone Lean 4.19 file. Run: lean PhysicalScope.lean
  Parts I–III reproduce the project's object.lean. Part IV checks the
  definitions in physical-conclusion.md §§0, 1, 3, 9 and the arithmetic
  requirement in the Quantum Computing Predicate §13.

  Search for "namespace PhysicalConclusion.ScopeCheck" to go to the proofs.
  Main results: causalFoundation, transfer, globalIff, scopeWithRemaining,
  arithmeticNeedsUnboundedRecords, twoSiteTest, noP0OnlyInference.

  A test of logical implication. No claim about the size of our universe.
-/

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

/- IV. Testing the scope of P0. -/
namespace PhysicalConclusion.ScopeCheck

-- Each operation at width n. The second input is ignored by unary operations.
inductive Operation where
  | zero | successor | predecessor | addition | multiplication | iterate

def result (op : Operation) (a b : Nat) : Nat :=
  match op with
  | .zero => 0
  | .successor => a + 1
  | .predecessor => a - 1
  | .addition | .iterate => a + b
  | .multiplication => a * b

-- One device has a fixed encoding, evolution and readout across the inputs.
-- R is the type of complete physical records at the output stage. A readout
-- of a subsystem can ignore the unused parts of such a record.
structure Device (R : Type) where
  encode : Nat → Nat → R
  evolve : R → R
  readout : R → Nat

def Performs {R : Type} (X : Device R) (op : Operation) (n : Nat) : Prop :=
  ∀ a b : Nat, a < 2^n → b < 2^n → (op = .predecessor → 0 < a) →
    X.readout (X.evolve (X.encode a b)) = result op a b

structure World where
  Item : Type
  Case : Type
  real : Item → Prop
  affects : Item → Case → Prop
  detected : Item → Case → Prop
  Record : Type
  available : Device Record → Prop

variable (W : World)

-- §0. The same case s witnesses both the effect and its detection.
def capacity (x : W.Item) : Prop := ∃ s, W.affects x s
def measurable (x : W.Item) : Prop := ∃ s, W.affects x s ∧ W.detected x s
def physical (x : W.Item) : Prop := W.real x ∧ capacity W x ∧ measurable W x
def omegaDomain (x : W.Item) : Prop := W.real x ∧ physical W x
def allPhysical : Prop := ∀ x, W.real x → physical W x
def sameDomain : Prop := ∀ x, W.real x ↔ omegaDomain W x

def firstPremise : Prop := ∀ x, W.real x → capacity W x
def secondPremise : Prop := ∀ x, W.real x ∧ capacity W x → measurable W x

theorem causalFoundation :
    allPhysical W ↔ firstPremise W ∧ secondPremise W := by
  constructor
  · intro p
    exact ⟨fun x hx => (p x hx).2.1, fun x hx => (p x hx.1).2.2⟩
  · rintro ⟨f1, f2⟩ x hx
    exact ⟨hx, f1 x hx, f2 x ⟨hx, f1 x hx⟩⟩

theorem identityOfTotalities : allPhysical W ↔ sameDomain W := by
  constructor
  · intro p x
    exact ⟨fun hx => ⟨hx, p x hx⟩, fun hx => hx.1⟩
  · intro eq x hx
    exact ((eq x).mp hx).2

-- Equality here is equality of membership predicates. The only extra input
-- for transferring an already established result is P0.
theorem domainEquality : allPhysical W ↔ W.real = omegaDomain W := by
  constructor
  · intro p
    exact funext fun x => propext ((identityOfTotalities W).mp p x)
  · intro eq
    apply (identityOfTotalities W).mpr
    unfold sameDomain
    exact fun x => Iff.of_eq (congrFun eq x)

theorem transfer :
    allPhysical W ↔
      (∀ property : (W.Item → Prop) → Prop,
        property (omegaDomain W) → property W.real) := by
  constructor
  · intro p property established
    exact Eq.mp (congrArg property ((domainEquality W).mp p).symm) established
  · intro carry
    exact carry (fun domain => ∀ x, domain x → physical W x) (fun _ hx => hx.2)

theorem physicalConsciousness (c : W.Item) (p : allPhysical W) (actual : W.real c) :
    omegaDomain W c ∧ physical W c :=
  ⟨⟨actual, p c actual⟩, p c actual⟩

-- §3. A different device may witness each operation and width.
def arithmetic : Prop :=
  ∀ n : Nat, 1 ≤ n → ∀ op : Operation,
    ∃ X : Device W.Record, W.available X ∧ Performs X op n

-- Interpret the actual object-language formulas. H and C are parameters.
-- All untouched predicate meanings are arbitrary: the obstruction below
-- holds for every assignment to the other conjuncts, including those on T.
structure Binding where
  x : W.Item
  H : W.Item
  C : W.Item
  s : W.Case

def item (b : Binding W) : Subject → W.Item
  | .x => b.x
  | .H => b.H
  | .C => b.C

def means (other : Binding W → Formula → Prop) (b : Binding W) : Formula → Prop
  | .neg p => ¬ means other b p
  | .conj p q => means other b p ∧ means other b q
  | .disj p q => means other b p ∨ means other b q
  | .imp p q => means other b p → means other b q
  | .iff p q => means other b p ↔ means other b q
  | .every .x p => ∀ x, means other {b with x := x} p
  | .someOf .x p => ∃ x, means other {b with x := x} p
  | .every .s p => ∀ s, means other {b with s := s} p
  | .someOf .s p => ∃ s, means other {b with s := s} p
  | .Real who => W.real (item W b who)
  | .CausesInS who => W.affects (item W b who) b.s
  | .MeasurableInS who => W.detected (item W b who) b.s
  | .InOmega who => omegaDomain W (item W b who)
  | .DEqualsOmega => sameDomain W
  | .ArithmeticOps => arithmetic W
  | p => other b p

variable (other : Binding W → Formula → Prop) (b : Binding W)

theorem originalCausalEquivalence : means W other b CausalEquivalence :=
  causalFoundation W

theorem originalTotalityIdentity : means W other b TotalityIdentity :=
  identityOfTotalities W

-- §1. This exact equivalence needs no assumption about Σ or Gödel.
theorem globalIff :
    means W other b GlobalConclusion ↔
      (means W other b P0 ∧ means W other b Conclusion) := by
  change (sameDomain W ∧ _) ↔ (allPhysical W ∧ _)
  exact ⟨fun h => ⟨(identityOfTotalities W).mpr h.1, h.2⟩,
         fun h => ⟨(identityOfTotalities W).mp h.1, h.2⟩⟩

-- §9. This checks exactly the final transfer. The argument from all
-- the stage inputs to Conclusion is an explicit hypothesis here.
theorem scopeWithRemaining (combined : means W other b CombinedInference) :
    means W other b ScopeOfP0 := by
  change means W other b RemainingInputs →
    (means W other b GlobalConclusion ↔ means W other b P0)
  intro rest
  constructor
  · intro global
    exact ((globalIff W other b).mp global).1
  · intro p
    have realises : means W other b RealisesAll := by
      exact ⟨⟨⟨p, rest.1, rest.2.1, rest.2.2.1⟩, rest.2.2.2.1,
        rest.2.2.2.2.1, rest.2.2.2.2.2.1⟩, rest.2.2.2.2.2.2⟩
    exact (globalIff W other b).mpr ⟨p, combined realises⟩

theorem globalNeedsArithmetic (global : means W other b GlobalConclusion) :
    arithmetic W := global.2.1.1.2.2.2

-- A counting lemma. A list covering the integers [0,k) has length ≥ k.
-- Removing one occurrence of k leaves every smaller integer available.
theorem lengthBound (k : Nat) (xs : List Nat) (covers : ∀ i, i < k → i ∈ xs) :
    k ≤ xs.length := by
  induction k generalizing xs with
  | zero => exact Nat.zero_le _
  | succ k ih =>
    have last := covers k (Nat.lt_succ_self k)
    have shorter : k ≤ (xs.erase k).length := by
      apply ih
      intro i hi
      exact (List.mem_erase_of_ne (Nat.ne_of_lt hi)).mpr
        (covers i (Nat.lt_succ_of_lt hi))
    have pos := List.length_pos_of_mem last
    rw [List.length_erase_of_mem last] at shorter
    omega

-- An all-width adder must at least return x + 0 for every x at each width.
-- This argument works for any finite capacity, however large.
theorem arithmeticNeedsUnboundedRecords (arith : arithmetic W)
    (records : List W.Record) (complete : ∀ r, r ∈ records) : False := by
  let n := records.length + 1
  have hn : 1 ≤ n := Nat.succ_pos _
  obtain ⟨X, _, performs⟩ := arith n hn .addition
  have lt : records.length < 2^n :=
    Nat.lt_trans (Nat.lt_succ_self _) (Nat.lt_two_pow_self (n := n))
  have covers : ∀ i, i < 2^n → i ∈ records.map X.readout := by
    intro i hi
    apply List.mem_map.mpr
    exact ⟨_, complete (X.evolve (X.encode i 0)),
      performs i 0 hi (Nat.lt_of_le_of_lt (Nat.zero_le i) hi) (by intro h; cases h)⟩
  have lower := lengthBound _ _ covers
  rw [List.length_map] at lower
  exact Nat.not_le_of_lt lt lower

-- A nonempty example. Each event is the state of one of two sites at
-- a particular time. A signal from either site becomes the next state
-- of the other. Time labels identify occurrences. They are not an extra
-- physical counter supplied to the readout.
abbrev PairState := Bool × Bool
abbrev Event := Nat × Bool

def tick (s : PairState) : PairState := (s.2, s.1)
def run : Nat → PairState → PairState
  | 0, s => s
  | n+1, s => tick (run n s)
def actualState (t : Nat) : PairState := run t (false, true)
def cell (site : Bool) (s : PairState) : Bool := if site then s.2 else s.1
def toggle (site : Bool) (s : PairState) : PairState :=
  if site then (s.1, !s.2) else (!s.1, s.2)

theorem reversible (s : PairState) : tick (tick s) = s := rfl

-- The comparison changes just one source. The other site itself holds
-- the measurable response. This is a direct-reading model of detection.
def changesOther (x : Event) (s : PairState) : Prop :=
  s = actualState x.1 ∧
  cell x.2 (toggle x.2 s) ≠ cell x.2 s ∧
  cell (!x.2) (toggle x.2 s) = cell (!x.2) s ∧
  cell (!x.2) (tick (toggle x.2 s)) ≠ cell (!x.2) (tick s)

def detectedAtOther (x : Event) (s : PairState) : Prop :=
  cell (!x.2) (tick s) = cell x.2 s ∧
  cell (!x.2) (tick (toggle x.2 s)) = !(cell x.2 s)

theorem eachSite (t : Nat) (site : Bool) :
    changesOther (t,site) (actualState t) ∧ detectedAtOther (t,site) (actualState t) := by
  unfold changesOther detectedAtOther
  change (actualState t = actualState t ∧ _) ∧ _
  dsimp only
  generalize actualState t = s
  rcases s with ⟨l,r⟩
  cases site <;> cases l <;> cases r <;> decide

def twoSites : World where
  Item := Event
  Case := PairState
  real := fun x => ∃ v : Bool, cell x.2 (actualState x.1) = v
  affects := changesOther
  detected := detectedAtOther
  Record := PairState
  available := fun X => ∃ n : Nat, X.evolve = run n

theorem everyEventReal (x : Event) : twoSites.real x := ⟨_, rfl⟩

theorem twoSiteP0 : allPhysical twoSites := by
  intro x hx
  obtain ⟨affects, detected⟩ := eachSite x.1 x.2
  exact ⟨hx, ⟨actualState x.1, affects⟩, ⟨actualState x.1, affects, detected⟩⟩

-- Five pairs of bits include two equal pairs. Lean checks all 2^10
-- combinations in the kernel. The general counting lemma above works
-- for arbitrarily large finite output spaces.
private theorem collisionBits :
    ∀ a b c d e f g h i j : Bool,
    ((a,b) = (c,d)) ∨ ((a,b) = (e,f)) ∨ ((a,b) = (g,h)) ∨ ((a,b) = (i,j)) ∨
    ((c,d) = (e,f)) ∨ ((c,d) = (g,h)) ∨ ((c,d) = (i,j)) ∨
    ((e,f) = (g,h)) ∨ ((e,f) = (i,j)) ∨ ((g,h) = (i,j)) := by
  decide

private theorem collision (a b c d e : PairState) :
    a = b ∨ a = c ∨ a = d ∨ a = e ∨ b = c ∨ b = d ∨ b = e ∨ c = d ∨ c = e ∨ d = e :=
  collisionBits a.1 a.2 b.1 b.2 c.1 c.2 d.1 d.2 e.1 e.2

-- Ordinary two-bit addition has seven possible outputs (0 through 6).
-- Five of them already suffice. No restriction is placed on the choice
-- of encoder, dynamics or decoder in this impossibility proof.
theorem noTwoBitAddition (X : Device PairState) : ¬ Performs X .addition 2 := by
  intro performs
  let record := fun a b => X.evolve (X.encode a b)
  have sums : ∀ a b, a < 4 → b < 4 → X.readout (record a b) = a + b :=
    fun a b ha hb => performs a b ha hb (by intro h; cases h)
  have v0 : X.readout (record 0 0) = 0 := sums 0 0 (by decide) (by decide)
  have v1 : X.readout (record 1 0) = 1 := sums 1 0 (by decide) (by decide)
  have v2 : X.readout (record 2 0) = 2 := sums 2 0 (by decide) (by decide)
  have v3 : X.readout (record 3 0) = 3 := sums 3 0 (by decide) (by decide)
  have v4 : X.readout (record 3 1) = 4 := sums 3 1 (by decide) (by decide)
  have same := collision (record 0 0) (record 1 0) (record 2 0) (record 3 0) (record 3 1)
  have distinct : ∀ {u v : PairState} {i j : Nat}, u = v →
      X.readout u = i → X.readout v = j → i ≠ j → False :=
    fun eq hi hj diff => diff (hi.symm.trans ((congrArg X.readout eq).trans hj))
  rcases same with h|h|h|h|h|h|h|h|h|h
  · exact distinct h v0 v1 (by decide)
  · exact distinct h v0 v2 (by decide)
  · exact distinct h v0 v3 (by decide)
  · exact distinct h v0 v4 (by decide)
  · exact distinct h v1 v2 (by decide)
  · exact distinct h v1 v3 (by decide)
  · exact distinct h v1 v4 (by decide)
  · exact distinct h v2 v3 (by decide)
  · exact distinct h v2 v4 (by decide)
  · exact distinct h v3 v4 (by decide)

theorem twoSiteNoArithmetic : ¬ arithmetic twoSites := by
  intro all
  obtain ⟨X, _, adds⟩ := all 2 (by decide) .addition
  exact noTwoBitAddition X adds

-- The conclusion fails on its required arithmetic conjunct, independently
-- of every other premise about proofs, consciousness and quantum mechanics.
theorem twoSiteTest (rest : Binding twoSites → Formula → Prop) (env : Binding twoSites) :
    means twoSites rest env F1 ∧ means twoSites rest env F2 ∧
    means twoSites rest env P0 ∧ means twoSites rest env Formula.DEqualsOmega ∧
    ¬ means twoSites rest env GlobalConclusion := by
  have causal := (causalFoundation twoSites).mp twoSiteP0
  exact ⟨causal.1, causal.2, twoSiteP0, (identityOfTotalities twoSites).mp twoSiteP0,
    fun h => twoSiteNoArithmetic (globalNeedsArithmetic twoSites rest env h)⟩

-- An explicit binding shows that the counterexample has a nonempty
-- participant domain. The values of H and C are irrelevant to the proof.
def sampleBinding : Binding twoSites :=
  ⟨(0,false), (1,true), (1,false), (false,true)⟩

theorem noP0OnlyInference (interpret : ∀ V : World, Binding V → Formula → Prop) :
    ¬ (∀ (V : World) (env : Binding V),
        means V (interpret V) env P0 → means V (interpret V) env GlobalConclusion) := by
  intro universal
  have check := twoSiteTest (interpret twoSites) sampleBinding
  exact check.2.2.2.2 (universal twoSites sampleBinding check.2.2.1)

#print axioms originalCausalEquivalence
#print axioms originalTotalityIdentity
#print axioms transfer
#print axioms globalIff
#print axioms scopeWithRemaining
#print axioms arithmeticNeedsUnboundedRecords
#print axioms noTwoBitAddition
#print axioms twoSiteTest
#print axioms noP0OnlyInference
end PhysicalConclusion.ScopeCheck
