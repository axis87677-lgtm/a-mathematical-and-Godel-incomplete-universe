# The Physical Conclusion Predicate

## A Mathematical and Gödel-Incomplete Universe

**Main result.** If everything real can make a causal difference, and a difference attributable to each such thing is measurable in principle, then everything real is physical in the sense defined below. The physical totality exhausts reality.

P1–P3 establish the mathematical, formal and deductive properties of that same totality from the inputs in §2. The result is a closed quantum system with unitary evolution and a consistent, physically realised theory T that is Gödel-incomplete in both senses. C4–C6 then yield a physical conscious capacity beyond T’s mechanical deductive reach.

The proof takes place in the English metalanguage. The notation **T ⊢ φ** always means that T itself has a finite proof of φ. This distinction matters when the argument reaches the consistency of T.

---

## 0. From causal capacity to physicalism

Fix the complete actual history h<sub>∗</sub>. Let Real(x) mean that x exists at some stage of this history. A case s specifies admissible conditions under which x could act. A causal difference may be direct or may pass through a chain of interactions.

| Symbol | Meaning |
|---|---|
| A(x,s) | In case s, x can make a causal difference to an outcome. |
| M(x,s) | That difference could be detected in principle, directly or through its consequences. |
| Cap(x) | There is an admissible case in which x can make a causal difference. |
| Meas(x) | There is an admissible case in which a difference caused by x is measurable in principle. |

The phrase *can do work* means having the capacity to make a difference. For example, a switch can alter a circuit’s output even if nobody ever presses it. No observer needs to have recorded the effect.

> **Cap(x) ⇔ ∃s A(x,s).**

> **Meas(x) ⇔ ∃s [A(x,s) ∧ M(x,s)].**

> **Physical(x) ⇔ Real(x) ∧ Cap(x) ∧ Meas(x).**

The same case s witnesses both the causal difference and its measurability. A measurement of something unrelated to x cannot qualify. By definition Meas(x) implies Cap(x).

### The two causal premises

> **F1 ⇔ ∀x [Real(x) → Cap(x)].**

> **F2 ⇔ ∀x [(Real(x) ∧ Cap(x)) → Meas(x)].**

F1 states that everything real has causal capacity. F2 states that each real thing with causal capacity can make at least one difference measurable in principle. The effect need never reach any particular observer.

### Derivation of P0

> **P0 ⇔ ∀x [Real(x) → Physical(x)].**

Choose an arbitrary x and suppose Real(x).

1. F1 gives Cap(x).
2. Real(x) and Cap(x) give Meas(x) by F2.
3. Combining these facts gives Real(x) ∧ Cap(x) ∧ Meas(x).
4. The definition gives Physical(x).
5. Discharge the supposition and generalise over x. This proves P0.

Conversely, P0 gives Cap(x) and Meas(x) for every real x by the definition of Physical. These imply F1 and F2. Hence

> **P0 ⇔ F1 ∧ F2.**

### What would contradict those premises?

By De Morgan’s laws,

> **¬P0 ⇔ ∃x [Real(x) ∧ (¬Cap(x) ∨ ¬Meas(x))].**

A real thing entirely without causal capacity violates F1. A real thing capable of making a difference, none of whose effects could ever be detected even indirectly, violates F2. An unmeasured effect by itself violates neither premise.

### Identity of the two totalities

Let D be all actual reality and Ω the physical part of actual reality.

> **D = {x ∣ Real(x)}.**

> **Ω = {x ∈ D ∣ Physical(x)}.**

By definition Ω ⊆ D. By P0 every x ∈ D lies in Ω, so D ⊆ Ω. Conversely, if D = Ω, then every real x belongs to Ω and is physical. Therefore

> **F1 ∧ F2 ⇔ P0 ⇔ D = Ω.**

This identity gives the argument its scope. Any result established for the whole of Ω applies to D by substitution, with the same history, physical relations, encoding and proof rules.

---

## 1. The conclusion to be proved

Let T be the deductive theory realised by Ω, H the human reasoner and C the conscious capacity exercised by H. Write ℱ = (A,I,R) for the physical production system and E for its encoding. In ℱ, A denotes the alphabet. A(x,s) in §0 denotes the causal relation.

The universe conclusion is

> **K<sub>Ω</sub>(Ω,T) ⇔**
>
> ClosedMath(Ω) ∧ ClosedQuantum(Ω) ∧ UnitaryEvolution(Ω)  
> ∧ ArithmeticOps(Ω) ∧ P2(Ω) ∧ ProofMatch(Ω,T)  
> ∧ EffectiveTheory(T) ∧ Consistent(T) ∧ Nontrivial(T)  
> ∧ G1Incomplete(T) ∧ G2Incomplete(T) ∧ PhysicalLimits(Ω,T).

The consciousness conclusion is

> **K<sub>C</sub>(Ω,T,C) ⇔**
>
> C ∈ Ω ∧ Physical(C) ∧ ExternalTo(C,T) ∧ ¬Mechanical(C).

The **Physical Conclusion Predicate** combines them.

> **Conclusion(Ω,T,C) ⇔ K<sub>Ω</sub>(Ω,T) ∧ K<sub>C</sub>(Ω,T,C).**

To express the claim that the very same system exhausts all reality, define

> **GlobalConclusion(D,Ω,T,C) ⇔ (D = Ω) ∧ Conclusion(Ω,T,C).**

Here *external* refers to what T can prove. The same C belongs to physical reality throughout the argument.

---

## 2. What it means for reality to satisfy the premises

Let Δ<sub>Ω</sub> collect the inputs to the universe proof. Let B collect the additional premises concerning H and C. The following table identifies the role of each predicate. Section 0 proves P0. Sections 3–8 use it throughout the deduction.

| Premise | What must hold together |
|---|---|
| **P0 · Causal capacity** | F1 and F2 give physicalism and D = Ω. |
| **Physical Configuration** | Every actual state, transition, symbol and proof record is physical by P0. Its role fixes what it encodes and how it is used. |
| **Physical Finite** | Each specified physical result is produced through finite local means from its stated inputs. |
| **Conscious-Agent-Bounded Reality** | Causal, constitutive or governing dependence in an admissible history determines the agent’s accessible domain. |
| **P1 · Turing** | Runs affecting the agent meet the four effective-method conditions. Their physical steps execute the specified instructions. |
| **P1 · Quantum Computing** | The six arithmetic operations have physical implementations across the stated finite input widths. |
| **P1 · Mathematical Totality** | All actual systems and endpoints belong to Ω. The shared-process premise covers every fundamental process and coupling. The joint system obeys the closed-system quantum postulate. |
| **P2 · Physical Formal System** | One finite production presentation faithfully matches the permitted transitions of Ω in both directions. |
| **P3 · Physical Gödel Incompleteness** | The same T has effective axioms and rules, physical proof correspondence, a common classical interpretation, truth-preserving inference and the proof-coding resources of §6. |
| **C4–C7 · Consciousness** | H carries out the consistency argument using C. C6 specifies the reach of mechanical reasoning. P0 gives C7 once C is identified as actual. |

Write P1<sub>in</sub>, P2<sub>in</sub> and P3<sub>in</sub> for these inputs to each stage. Foundations combines P0 with the physical-role, finiteness and agent-domain conditions. The physical-role condition fixes a symbol’s meaning by its couplings and use.

> **Δ<sub>Ω</sub> ⇔ Foundations ∧ P1<sub>in</sub> ∧ P2<sub>in</sub> ∧ P3<sub>in</sub>.**

> **RealisesAll(Ω,T,H,C) ⇔ Δ<sub>Ω</sub> ∧ B.**

All symbols refer to one assignment of the history, physical laws, encoding, production rules, axioms, proof test and interpretation. In particular, the theory whose consistency is established in §5 is exactly the theory whose proof predicate occurs in §§6–8. The proof derives consistency, G1, G2 and the conclusion about C.

The inputs can also be read as one conjunction of the following tests. Each name abbreviates the corresponding requirement in the sections indicated.

| Group | Required conjunction |
|---|---|
| **Foundations (§§0, 3)** | P0 ∧ PhysicalRole ∧ PhysicalFinite ∧ AgentReality |
| **P1<sub>in</sub> (§3)** | CausalCoverage ∧ EffectiveRuns ∧ ChurchTuring ∧ Implementation ∧ SharedProcesses ∧ FaithfulCaseEncoding ∧ Parts ∧ Endpoints ∧ JointQM ∧ ArithmeticImplementations |
| **P2<sub>in</sub> (§4)** | FiniteAlphabet ∧ FaithfulEncoding ∧ FiniteInitialPresentation ∧ FiniteProductionSchemes ∧ ExactTransitionMatch |
| **P3<sub>in</sub> (§§4–6)** | EffectiveAxiomGeneration ∧ EffectiveSyntax ∧ EffectiveRules ∧ PhysicalProofRealisation ∧ ClassicalTheory ∧ CommonInterpretation ∧ PreservesTruth ∧ StandardProofCoding ∧ DiagonalSubstitution ∧ D1 ∧ D2 ∧ D3 |
| **B (§8)** | C4 ∧ C5 ∧ C6 |

Let Σ abbreviate all the remaining inputs after P0 has been accepted.

> **Σ ⇔ PhysicalRole ∧ PhysicalFinite ∧ AgentReality**  
> **∧ P1<sub>in</sub> ∧ P2<sub>in</sub> ∧ P3<sub>in</sub> ∧ B.**

> **RealisesAll(Ω,T,H,C) ⇔ P0 ∧ Σ ⇔ F1 ∧ F2 ∧ Σ.**

---

## 3. From the agent’s reality to the physical totality

### Physical configurations and finite results

For a specified actual result x, let S(x) and T(x) denote its state and transition occurrences. Each such occurrence c is real, so §0 gives Physical(c). Generalising over these occurrences proves PhysicalConfiguration(x). Here T(x) is the transition set in the Physical Finite Predicate. The letter T alone denotes the deductive theory.

> **PhysicalConfiguration(x) ⇔ ∀c ∈ S(x) ∪ T(x), Physical(c).**

> **FiniteLocalProduction(c) ⇔**
>
> [FiniteProcedure(c) ∨ SeparateDiscreteLocalProduction(c)]  
> ∧ ¬RequiresInfiniteWhole(c).

> **PhysicalFinite(x) ⇔ FinitePhysicalResult(x) ∧ FiniteProduction(x)**  
> ∧ ∀c ∈ S(x) ∪ T(x), FiniteLocalProduction(c).

The Physical Finite Predicate applies to every specified result in the computation. Each elementary interaction uses a bounded region, finite participating configurations and finitely many instructions of finite symbol length. A finite sequence of these productions takes a finite sum of operation counts. The surrounding history can continue indefinitely.

### The agent’s domain

For any conscious agent a, the membership predicate is

> **R(a,x) ⇔ ∃h ∈ ℋ<sub>a</sub> ∃t ∈ T<sub>a</sub>(h)**
>
> [C<sub>h</sub>⁺(x,a,t) ∨ S<sub>h</sub>(x,a,t) ∨ G<sub>h</sub>(x,a,t)].

The three alternatives express causal influence, constitutive dependence and a governing constraint. For membership, one such relationship at one time in one admissible history of that agent suffices. For the actual totality, fix h<sub>∗</sub> once and use it for every actual claim.

### Effective methods and coverage

Each interaction affecting the agent belongs to a run with finitely many exact instructions in finite symbols, a result in finitely many steps, a procedure a human could carry out in principle with paper and pencil, and no need for ingenuity at each step. P1 invokes the Church–Turing thesis in the following direction.

> **EffectiveMethod(m) ∧ Obtains(m,f) ⇒ f ∈ S,**

where S is the class of Turing-computable functions.

For an implementing step k at instruction j, the physical relation D<sub>k</sub> agrees with the method’s mathematical transition T<sub>m</sub>(j,·). The shared-process premise supplies such a match for every fundamental process p, including couplings beyond the agent’s reach. The match preserves input, transformation and output roles across every relevant case z.

> **D<sub>p</sub>(z) ⇔ D<sub>k</sub>(z) ⇔ T<sub>m</sub>(j,z).**

Let ρ<sub>p</sub> faithfully encode the physical case (t,x,y) in these roles. For each p use the matched instruction to specify its law independently of the outcome being tested.

> **L<sub>σ(p)</sub>(t,x,y) ⇔ T<sub>m</sub>(j,ρ<sub>p</sub>(t,x,y)).**

Substitution gives K<sub>h∗</sub>(p,t,x,y) ⇔ L<sub>σ(p)</sub>(t,x,y) for every case. This proves **Cover<sub>h∗</sub>(σ)**. Define R<sub>σ</sub>(p,t,x,y) by that same law. Fixing p recovers its individual rule, so one indexed relation retains all processes and connections.

### Closure and quantum evolution

Write A<sub>h∗</sub>(x) for Real(x) in the notation of the Mathematical Totality Predicate. Section 0 gives D = Ω. Substituting this equality into the definition of D proves

> **Total<sub>h∗</sub>(Ω) ⇔ ∀x [x ∈ Ω ⇔ A<sub>h∗</sub>(x)].**

By Parts, every member of every actual universe is actual. By Endpoints, every physical relation has two actual endpoints. Totality therefore places every subsystem and both ends of each interaction inside Ω. No interaction crosses its boundary. For every additional actual universe V,

> **Actual<sub>h∗</sub>(V) ⇒ V ⊆ Ω ⇒ Ω ∪ V = Ω.**

Let 𝕀 index the universes. The structure (Ω, (U<sub>h∗,i</sub>)<sub>i∈𝕀</sub>, R<sub>σ</sub>) retains all the laws, contains their participants and absorbs every actual universe. For any size of 𝕀 this proves the four conjuncts of

> **ClosedMath(Ω) ⇔**
>
> Total<sub>h∗</sub>(Ω)  
> ∧ OneMath<sub>h∗</sub>(Ω,σ)  
> ∧ Closed<sub>h∗</sub>(Ω)  
> ∧ Absorbs<sub>h∗</sub>(Ω).

P1’s joint quantum premise supplies a common quantum state space and dynamics for the whole, including correlations and couplings. The closure just proved excludes any external physical environment. Applying the closed-system quantum postulate gives

> **|Ψ(t₂)⟩ = U(t₂,t₁)|Ψ(t₁)⟩**, with **U†U = UU† = I**.

This proves **ClosedQuantum(Ω) ∧ UnitaryEvolution(Ω)**. The initial joint state and the specified evolution determine the joint state at each later time.

### Arithmetic performed in that totality

For a physical system X, let E<sub>X</sub> encode inputs and D<sub>X</sub> read outputs. P1 identifies the operation by

> **Performs(X,f) ⇔ ∀x ∈ Dom(f), D<sub>X</sub>(U<sub>X</sub>E<sub>X</sub>(x)) = f(x).**

If E<sub>Y</sub> = VE<sub>X</sub>, U<sub>Y</sub>V = VU<sub>X</sub> and D<sub>Y</sub>V = D<sub>X</sub>, substitution gives D<sub>Y</sub>U<sub>Y</sub>E<sub>Y</sub> = D<sub>X</sub>U<sub>X</sub>E<sub>X</sub>. The same operation occurs in Y.

| Physical operation | Arithmetic result |
|---|---|
| Vacuum occupation | Zero |
| Successful creation on a definite occupation state | n + 1 |
| Successful annihilation at positive occupation | n − 1 |
| Quantum addition acting across superposed inputs | a + b |
| Product of number observables on a joint occupation state | ab |
| k successive applications of a successor operation | a + k |

Let 𝒪<sub>n</sub> contain these operations with n-bit inputs and sufficient output space. Write X ≼ Ω for a physical subsystem of Ω. The implementations specified in P1, including any transferred by the equality above, witness

> **ArithmeticOps(Ω) ⇔ ∀n ≥ 1 ∀f ∈ 𝒪<sub>n</sub> ∃X ≼ Ω, Performs(X,f).**

This is the operational meaning of Peano arithmetic in P1. Section 6 states the exact additional facts about what T proves concerning finite proof records.

---

## 4. P2 and the physical derivations of T

Let A be a finite nonempty alphabet of physical symbols, I a finite nonempty set of initial words and R a finite collection of effective production schemes. Let E map the configurations of Ω injectively to nonempty finite words. Let C₀(Ω) denote the permitted starts. The same rules apply at every step.

> **I = E[C₀(Ω)].**

> **∀c ∀w ∈ A⁎ [E(c) ⇒ᵣ w ⇔ ∃d (c →<sub>Ω</sub> d ∧ w = E(d))].**

Here ⇒ᵣ means one rewrite and A⁎ includes every finite word. These are the uniform production conditions of P2. They apply to the full configuration domain being identified with reality.

### Proof of reachability

At length zero the correspondence follows from the definition of I. Given a matching pair of finite sequences, the forward direction of the rewrite equivalence supplies a physical successor for every next rewrite. The reverse direction supplies a rewrite for every next physical step. Induction on length and injectivity of E give

> **∀c [Reachable<sub>Ω</sub>(c) ⇔ Derivable<sub>ℱ</sub>(E(c))].**

The witnesses A, I, R and E therefore establish **P2(Ω)**.

### From production to effective axioms

The production axioms I are finite. Enumerate finite candidate derivations in order of encoded length and check their starting words, rule applications and outputs. Every valid finite derivation eventually appears. The derivable words are therefore recursively enumerable.

For the deductive theory let Γ = Ax(T). Under the P2–P3 correspondence, an effective test recognises axiom records and reads their sentences. The reachable axiom records output exactly Γ. Applying that test to each word as it appears enumerates Γ. A finite list of axioms or an independent effective generator for Γ also suffices.

Together with effective syntax and inference rules, this gives

> **EffectiveTheory(T) ⇔ RE(Γ) ∧ EffectiveSyntax(T) ∧ EffectiveRules(T).**

For recursively enumerable axioms, a finite proof certificate includes the enumeration evidence for each axiom used. Checking finite certificates and printing their conclusions enumerates the theorems of T.

### Which physical records count as proofs?

Let ProofState<sub>T</sub>(c,φ) mean that c carries a complete, valid T-proof of φ. Define

> **PhysProv<sub>Ω,T</sub>(φ) ⇔ ∃c [Reachable<sub>Ω</sub>(c) ∧ ProofState<sub>T</sub>(c,φ)].**

Every such record yields a valid T-proof by its certificate. The physical realisation premise supplies a reachable proof record for each theorem of T. These two directions give

> **ProofMatch(Ω,T) ⇔ ∀φ ∈ Sent(T) [(T ⊢ φ) ⇔ PhysProv<sub>Ω,T</sub>(φ)].**

The test covers every channel by which Ω produces a purported proof of T. For example, a machine printing the words “0 = 1” has produced an inscription. It would have to supply a valid derivation to witness PhysProv<sub>Ω,T</sub>(0 = 1).

---

## 5. Global compatibility proves consistency

Let Γᵢ contain the requirements of system i and Γ<sub>J</sub> those governing their connections. Let ℋ be the family of admissible histories. Set

> **Γ<sub>physical</sub> = Γ<sub>J</sub> ∪ ⋃<sub>i∈𝕀</sub> Γᵢ.**

> **W<sub>Λ</sub> = {h ∈ ℋ ∣ ∀φ ∈ Λ, v<sub>h</sub>(φ) = 1}.**

> **Compatible(Λ) ⇔ W<sub>Λ</sub> ≠ ∅.**

By De Morgan’s laws,

> **¬Compatible(Λ) ⇔ ∀h ∈ ℋ ∃φ ∈ Λ, v<sub>h</sub>(φ) = 0.**

Coverage in §3 makes h<sub>∗</sub> a common witness for the physical requirements expressing agreement with the assigned laws. P3 requires the interpretation M<sub>∗</sub> of that same history to satisfy all remaining axioms of T, including its arithmetic axioms and the claims linking physical records to their codes. Thus

> **h<sub>∗</sub> ∈ W<sub>Γₚ</sub> ∩ W<sub>Γ</sub>**, where Γₚ abbreviates Γ<sub>physical</sub>.

One history satisfies all these claims together. If two systems share a bit at a given time, both use the value of that very bit at that time. An earlier or later value concerns a different claim.

The classical interpretation gives each sentence a value u ∈ {0,1}. For u = v<sub>h</sub>(φ) and w = v<sub>h</sub>(ψ), the truth operations of P1 give

> **v<sub>h</sub>(¬φ) = 1 − u,**
>
> **v<sub>h</sub>(φ ∧ ψ) = uw,**
>
> **v<sub>h</sub>(φ ∨ ψ) = 1 − (1 − u)(1 − w),**
>
> **v<sub>h</sub>(φ → ψ) = 1 − u(1 − w).**

In particular, v<sub>h</sub>(φ ∧ ¬φ) = u(1 − u) = 0.

### Proof

Assume every rule of T preserves truth in M<sub>∗</sub>, respecting variable assignments and any assumptions still open. Axioms are true there. Each inference preserves truth from its premises. Induction on a finite proof therefore gives

> **T ⊢ φ ⇒ M<sub>∗</sub> ⊨ φ.**

If T proved both φ and ¬φ, their values in that same history would both be 1. Yet the second value would be 1 − 1 = 0. Hence

> **Consistent(T) ⇔ ¬∃φ ∈ Sent(T) [(T ⊢ φ) ∧ (T ⊢ ¬φ)].**

The arithmetic of M<sub>∗</sub> distinguishes 0 and 1. Thus T ⊬ 0 = 1, giving a specific witness to **Nontrivial(T)**. Classical explosion also gives the converse route from nontriviality to consistency, since deriving a contradiction would allow every sentence to be derived.

**∎**

---

## 6. P3 and the two incompleteness conclusions

### Proof coding in this same theory

Let ⊥ abbreviate 0 = 1. Use the finite certificates of §4. Write ⌜φ⌝ for the numeral of the code of φ. The arithmetic interpretation in M<sub>∗</sub> uses the standard natural numbers for these codes, and Proof<sub>T</sub>(p,q) holds there exactly when p passes the proof check for q.

> **□φ ≡ Prov<sub>T</sub>(⌜φ⌝) ≡ ∃p Proof<sub>T</sub>(p,⌜φ⌝).**

> **Con<sub>T</sub> ≡ ¬□⊥.**

Thus M<sub>∗</sub> ⊨ □φ if and only if a finite T-proof of φ exists. Section 5 has already excluded such a proof of ⊥. Consequently **M<sub>∗</sub> ⊨ Con<sub>T</sub>**.

Use the manuscript’s three Hilbert–Bernays–Löb conditions for this proof predicate.

| Condition | What T can do |
|---|---|
| **D1** | If T ⊢ φ, then T ⊢ □φ. |
| **D2** | T ⊢ □φ → □□φ. |
| **D3** | T ⊢ □(φ → ψ) → (□φ → □ψ). |

For diagonal substitution, let diag(n) substitute the numeral for n into the formula coded by n. Use the P3 representation D(x,y) of its graph. For each concrete input n, T verifies that D(n̄,y) holds exactly when y equals the numeral for diag(n).

Form θ(x) ≡ ∃y [D(x,y) ∧ ¬Prov<sub>T</sub>(y)]. Let n be the code of θ and G be θ(n̄). The code of G is diag(n). Evaluating D on this numeral inside T gives

> **T ⊢ G ↔ ¬□G.**

### First incompleteness

Suppose T ⊢ G. By D1, T ⊢ □G. By the fixed point, T ⊢ ¬□G. Consistency excludes this pair. Hence T ⊬ G.

Since no ordinary finite proof of G exists, the exact code interpretation gives M<sub>∗</sub> ⊨ ¬□G. The fixed point is a theorem and so holds in M<sub>∗</sub> by §5. Thus M<sub>∗</sub> ⊨ G. A T-proof of ¬G would contradict truth preservation. Hence T ⊬ ¬G.

The same G witnesses both halves of

> **G1Incomplete(T) ⇔ ∃φ ∈ Sent(T) [(T ⊬ φ) ∧ (T ⊬ ¬φ)].**

### Second incompleteness

1. From T ⊢ G → ¬□G, applying D1 and D3 gives **T ⊢ □G → □¬□G**.
2. D2 gives **T ⊢ □G → □□G**.
3. The logical theorem □G → (¬□G → ⊥), by D1 and two applications of D3, gives **T ⊢ □□G → (□¬□G → □⊥)**.
4. Together these give **T ⊢ □G → □⊥**. Contraposition yields **T ⊢ Con<sub>T</sub> → ¬□G**.
5. The reverse direction of the fixed point now gives **T ⊢ Con<sub>T</sub> → G**. A T-proof of Con<sub>T</sub> would therefore give a T-proof of G, which we have ruled out.

This proves **G2Incomplete(T)**, defined by T ⊬ Con<sub>T</sub>. Combining the truth and proof statements gives

> **(M<sub>∗</sub> ⊨ Con<sub>T</sub>) ∧ (T ⊬ Con<sub>T</sub>).**

---

## 7. Transfer to the whole physical system

For every sentence φ, §4 gives PhysProv<sub>Ω,T</sub>(φ) ⇒ T ⊢ φ. By contraposition, T ⊬ φ implies that Ω has no reachable valid T-proof record of φ. Apply this to G, ¬G and Con<sub>T</sub>. A pair of contradictory proof records would likewise contradict §5.

> **PhysicalLimits(Ω,T) ⇔**
>
> ¬∃φ [PhysProv<sub>Ω,T</sub>(φ) ∧ PhysProv<sub>Ω,T</sub>(¬φ)]  
> ∧ ∃φ [¬PhysProv<sub>Ω,T</sub>(φ) ∧ ¬PhysProv<sub>Ω,T</sub>(¬φ)]  
> ∧ ¬PhysProv<sub>Ω,T</sub>(Con<sub>T</sub>).

The quantifiers range over sentences of the same T. These limits concern every valid physical proof of T throughout Ω, including records beyond any one observer’s reach. In the terminology of P3, we have proved

> **PhysicalTheory(Ω,T) ∧ Consistent(T) ∧ G1Incomplete(T) ∧ G2Incomplete(T)**,

where

> **PhysicalTheory(Ω,T) ⇔ P2(Ω) ∧ ProofMatch(Ω,T).**

Sections 3–7 prove every conjunct of the universe conclusion.

> **Δ<sub>Ω</sub> ⇒ K<sub>Ω</sub>(Ω,T).**

**∎**

---

## 8. The conclusion concerning consciousness

**C1–C3** follow from §§5–7. T is consistent, the argument in the metalanguage establishes its consistency from the common history and truth preservation, and T has no internal proof of Con<sub>T</sub>.

Let r be the particular act of reasoning in which H carries out that argument. Let Establishes(C,φ) mean that C supplies the capacity by which H reaches φ through a sound argument. Define externality relative to T by

> **ExternalTo(C,T) ⇔ ∃φ ∈ Sent(T) [Establishes(C,φ) ∧ (T ⊬ φ)].**

The remaining premises B specify what is true of the human reasoner and this reasoning.

| Premise | Content used in the proof |
|---|---|
| **C4 · Human reasoning** | H is an actual human reasoner who carries out the argument of §§5–6 through the conclusion that Con<sub>T</sub> is true. |
| **C5 · Identification** | C is the actual conscious capacity responsible for this act of reasoning. |
| **C6 · Mechanical correspondence** | Every sentence of T that C establishes by entirely mechanical reasoning has a corresponding valid derivation in T. |

In C6, Mechanical(C) means that the capacity exercised here is entirely mechanical. P1 concerns the dynamics of physical transitions. C6 concerns which conclusions of mechanical reasoning can be justified using T’s axioms and rules. The implication used is

> **∀φ ∈ Sent(T) [(Mechanical(C) ∧ Establishes(C,φ)) ⇒ (T ⊢ φ)].**

This is the exhaustive correspondence premise about mechanical reasoning. It is stronger than ProofMatch, which concerns valid proof records of T.

### Proof

By C4 and C5, the argument of §§5–6 is an actual exercise of C. Its premises hold by Δ<sub>Ω</sub>, and its conclusion is true by §6. Thus Establishes(C,Con<sub>T</sub>). Since T ⊬ Con<sub>T</sub>, this particular sentence witnesses **ExternalTo(C,T)**.

Suppose Mechanical(C). Apply C6 with φ = Con<sub>T</sub>. We obtain T ⊢ Con<sub>T</sub>, contradicting §6. By modus tollens, **¬Mechanical(C)**.

### C7 — Physicality of consciousness

C4 and C5 identify an actual exercise of C, so Real(C). Apply the same causal argument used for every other actual participant.

> **Real(C) ⇒ Cap(C)** by F1.

> **Real(C) ∧ Cap(C) ⇒ Meas(C)** by F2.

> **Real(C) ∧ Cap(C) ∧ Meas(C) ⇒ Physical(C)** by definition.

Thus C belongs to Ω. This derives C7 directly from P0 and the actuality of C. Its physical status is compatible with establishing a sentence outside T’s deductive reach. Combining the results gives

> **C ∈ Ω ∧ Physical(C) ∧ ExternalTo(C,T) ∧ ¬Mechanical(C).**

**∎**

---

## 9. The combined inference

Take any interpretation of the predicates with the meanings and shared data fixed in §§1–2. Assume RealisesAll(Ω,T,H,C). By conjunction elimination, Δ<sub>Ω</sub> and B both hold. Section 7 gives K<sub>Ω</sub>. Section 8 gives K<sub>C</sub>. Conjunction introduction and the definition in §1 yield

> **RealisesAll(Ω,T,H,C) ⇒ Conclusion(Ω,T,C).**

Equivalently, no interpretation with those meanings makes every premise true and the conclusion false. Writing M for an interpretation of the whole argument, this says

> **¬∃M [(M ⊨ RealisesAll) ∧ (M ⊭ Conclusion)].**

The contrapositive, expanded by De Morgan’s laws, gives the same result from the other direction.

> **¬Conclusion(Ω,T,C) ⇒**
>
> ¬Foundations ∨ ¬P1<sub>in</sub> ∨ ¬P2<sub>in</sub> ∨ ¬P3<sub>in</sub> ∨ ¬B.

For the universe conclusion alone, §7 gives the sharper statement

> **¬K<sub>Ω</sub>(Ω,T) ⇒ ¬Foundations ∨ ¬P1<sub>in</sub> ∨ ¬P2<sub>in</sub> ∨ ¬P3<sub>in</sub>.**

### What follows once physicalism is accepted?

Assume P0. By §0, D = Ω. If Σ holds, §2 gives RealisesAll. The combined inference then gives Conclusion(Ω,T,C). Together these establish

> **P0 ⇒ [Σ ⇒ GlobalConclusion(D,Ω,T,C)].**

Take the contrapositive inside the brackets. Anyone accepting P0 while denying the global conclusion must reject at least one of the remaining inputs.

> **P0 ∧ ¬GlobalConclusion(D,Ω,T,C) ⇒ ¬Σ.**

In particular, once P0 is accepted, the claim that the proof covers only a proper physical subset of reality would require an x ∈ D with x ∉ Ω. That would contradict D = Ω.

Conversely GlobalConclusion includes D = Ω, which implies P0. Combining the two directions gives the precise dependency of the full claim on its foundation.

> **Σ ⇒ [GlobalConclusion(D,Ω,T,C) ⇔ P0].**

With the other inputs fixed and satisfied, P0 is necessary and sufficient for the conclusion about all reality. P1’s effective methods, P2’s production correspondence, P3’s proof conditions and C6 each do separate work in establishing that result.

### Application to actual reality

Let M<sub>actual</sub> interpret the entire argument in actual reality, using the same h<sub>∗</sub>, Ω, T, H and C throughout. Its interpretation of T is the M<sub>∗</sub> used above. Substitute M<sub>actual</sub> into the result just proved.

> **If M<sub>actual</sub> ⊨ F1 ∧ F2 ∧ Σ,**
>
> **then M<sub>actual</sub> ⊨ GlobalConclusion(D,Ω,T,C).**

---

**If reality is everything specified by these premises, then reality in its totality is one closed mathematical and quantum system governed by unitary evolution. Its physically realised deductive system is consistent and Gödel-incomplete in both senses. Consciousness remains part of physical reality and exercises a non-mechanical capacity beyond the deductive reach of that same system.**

**∎**