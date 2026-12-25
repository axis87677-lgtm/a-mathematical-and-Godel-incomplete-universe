# P1 — The Turing Predicate

## Effective methods in naturally occurring quantum processes

**Claim.** The physical transitions of a quantum process perform a Turing-computable mathematical operation (in the conscious agents reality) when one finite rule lets a person follow those transitions on paper and obtain the same designated result for every allowed input.

The physical configurations carry the symbols. Their physical roles determine what is read, what changes and what counts as the result. The person idealising the process on paper calculates the successive values. They need no apparatus to reproduce the interaction itself.

## 1. Imported predicates

P1 takes the following results as given in their stated domains.

| Predicate | What P1 uses |
|---|---|
| Physical Configuration Predicate | The states and transitions involved in producing the result are physical. |
| Physical Finite Predicate | The specified result is produced from the stated inputs through finitely many elementary physical operations by finite local means. |
| Predicate of Conscious-Agent-Bounded Reality | The agent’s accessible domain includes direct and indirect causal influences in each admissible history. |

I use P0 throughout. Everything real is physical. A symbol is a physical configuration in its specified role.

For each result r covered by the first two predicates, write

> **Grounded(r) ⇔ PhysicalConfiguration(r) ∧ PhysicalFinite(r).**

The result can be an intermediate configuration, the output of a larger computation or a measurement record. The surrounding physical history can continue indefinitely.

## 2. The physical process and its method

Fix a conscious agent a and a physically admissible history h. Write QP for the class of naturally occurring quantum runs considered for that agent in that history.

| Symbol | Meaning |
|---|---|
| Q | An individual physical run in QP |
| Stp(Q) | The ordered interaction occurrences in Q |
| d | The physical procedure carried out in Q |
| X and Y | Its permitted input and output codes |
| Exec(d,x) | All permitted executions of d on input x |
| Result(e,r) | Execution e reaches its designated result r |
| m | The method whose instructions describe the physical updates in their specified roles |
| S | The Turing-computable functions on the stated finite codes |

Fix the preparation, input and output roles, and the criterion for completion before evaluating the procedure. Every permitted input admits at least one execution. Use finite codes whose validity can be determined by a fixed procedure.

P1 takes as a premise that each permitted execution of the procedure reaches its designated result. This is the completion clause also used in §6.1 of the Mathematical Totality Predicate. Apply the two imported predicates to that result in the execution that produces it.

> **Results(d) ⇔ ∀x ∈ X, ∀e ∈ Exec(d,x),**  
> **∃r [Result(e,r) ∧ Grounded(r)].**

The same method m applies across all inputs of d. Different procedures can have different methods. Write m<sub>Q</sub> for the method of the procedure executed in Q.

## 3. The four conditions for an effective method

The [Stanford Encyclopedia of Philosophy, §1](https://plato.stanford.edu/entries/church-turing/) gives the four conditions. Section 1.2 explains their connection to Turing computability. [Turing, §§1 and 9](https://cs.stanford.edu/people/trevisan/cs172-07/turing36.pdf) develops the correspondence between the operations of a human calculator and the configurations of a machine.

| Condition | Physical application |
|---|---|
| **E1(m) · Finite exact instructions** | One finite list of exact instructions, each expressed in finitely many symbols, specifies the operations for every allowed input. |
| **E2(m) · Finite completion** | On each allowed input the method reaches the specified result after finitely many steps. |
| **E3(m) · Paper and pencil** | From the input a person can write the starting record, calculate each next record, recognise the end and read the result using finitely many prescribed operations on marks at each stage. |
| **E4(m) · No ingenuity** | The current record and the fixed instructions determine the next operation or final answer without requiring insight or a new choice of rule. |

> **Eff(m) ⇔ E1(m) ∧ E2(m) ∧ E3(m) ∧ E4(m).**

### How the physical rule supplies the instructions

Consider a physical system with a finite list of distinguishable working configurations. Suppose the configurations retain everything the fixed law needs to determine the next configuration or the final answer. Give each configuration a finite code. The starting code is obtained from the input by a fixed operation on marks.

For each code, write the successor code or the final answer in the corresponding row. This gives a finite instruction table. A person reads the current row, writes the indicated code and repeats. The fixed physical rule supplies the entries. The table supplies E1, E3 and E4. Section 4 gives E2.

A single finite rule can also cover arbitrarily large finite inputs. Appendix A gives such a rule for quantum circuits.

## 4. How physical completion gives completion on paper

Let E(c) be the paper record for physical configuration c. Use corresponding stages of the physical process and the calculation. The stages span the execution from its initial configuration to the designated result. Each stage before the result advances the physical execution by at least one elementary operation. A paper update can require several operations on marks.

The implementation premise fixes the following relationships for every allowed input and every reachable stage.

| Physical role | Corresponding paper operation |
|---|---|
| Initial configuration c₀ on input x | E(c₀) = Start<sub>m</sub>(x) |
| Physical transition c → c′ between stages | E(c′) = Next<sub>m</sub>(E(c)) |
| Designated completion | Final(c) ⇔ Halt<sub>m</sub>(E(c)) |
| Readout at completion | Output(c) = Read<sub>m</sub>(E(c)) |

Write **Implementation(d,m)** for this correspondence of stages, with the same encoding E throughout. Assume E1, E3 and E4 for m.

**Proof of E2.** Fix an input x and an execution e. By Results(d), e reaches its designated result r. By the Physical Finite Predicate, producing r in this execution takes finitely many physical operations. Write its successive stages as

> **c₀ → c₁ → ⋯ → cₙ.**

Take cₙ to be the first final stage. The starting paper record is E(c₀). If the paper record at stage i is E(cᵢ), applying the prescribed update gives E(cᵢ₊₁). Induction gives agreement through stage n.

At cₙ the physical result has been produced. By the completion condition the paper method halts there, and by the readout condition it returns the physical output. E3 gives a finite calculation at each of the finitely many stages. An initially final configuration allows n = 0.

The same argument applies to every permitted input. Thus E2 holds. ∎

### The function obtained

E4 makes the prescribed calculation definite. Fix x. Every permitted execution starts with the same encoded input and follows the same record updates. All therefore give the same designated output, even if their physical details differ. Call this output f(x).

Write Obt(m,f) when m returns f(x) on every permitted input x. Write Performs(d,f) when, for every permitted input x, every execution of d on x reaches the output f(x). We have proved

> **Results(d) ∧ Implementation(d,m) ∧ E1(m) ∧ E3(m) ∧ E4(m)**  
> **⇒ Eff(m) ∧ ∃f [Obt(m,f) ∧ Performs(d,f)].**

## 5. The Turing Predicate

The Church–Turing thesis is used in the following direction.

> **CT ⇔ ∀m ∀f [(Eff(m) ∧ Obt(m,f)) ⇒ f ∈ S].**

Define the physical application conditions for a procedure d and its method m.

> **Applies(d,m) ⇔ Results(d) ∧ Implementation(d,m)**  
> **∧ E1(m) ∧ E3(m) ∧ E4(m).**

Under the physical reading of P1, a process is mathematical in its specified role when its physical dynamics perform a mathematical function. For this part of P1 write

> **Math(d) ⇔ Physical(d) ∧ ∃f ∈ S, Performs(d,f).**

**Deduction.** Choose any physical procedure d in scope. Section 4 gives a function f obtained by the effective method m and physically performed by d. CT gives f ∈ S. The step equations identify the physical transformations, and f specifies their combined input–output effect.

> **Physical(d) ∧ Applies(d,m) ∧ CT ⇒ Math(d).**

Let D be the collection of procedures in QP for which a definite output is claimed. Fix this domain before testing the claim. The class premise assigns a method to each procedure before varying its input.

> **P1a ⇔ ∀d ∈ D, ∃m, Applies(d,m).**

The Turing part of P1 states

> **P1<sub>Turing</sub> ⇔ ∀d ∈ D, ∃m, ∃f ∈ S,**  
> **[Physical(d) ∧ Eff(m) ∧ Obt(m,f) ∧ Performs(d,f)].**

By P0 every actual d in D is physical. Apply the preceding deduction to each d, retaining the same witnesses m and f. Therefore, for the actual history,

> **P0 ∧ P1a ∧ CT ⇒ P1<sub>Turing</sub>.** ∎

In the notation of the Physical Conclusion Predicate, the E1–E4 result for the assigned methods supplies **EffectiveRuns**. The stage correspondence supplies **Implementation** for the steps that execute those methods.

### Quantum measurement and the specified result

Applying a Hadamard gate to the basis state 0 gives probabilities ½ and ½ for a basis measurement. A person can calculate both probabilities. A measurement produces one record. Applying the same gate twice before measurement gives probabilities 1 and 0. In that case the person can also calculate the definite output bit.

When a physical register carries a definite answer, the predicate above identifies the function it performs. When several outcomes are possible for one preparation, the calculable quantity can be the probability law. A single sample supplies a record of the outcome. To apply Performs to the numerical probability itself, the physical procedure must actually output that number.

For these cases let x encode the preparation and dynamics, let y be a valid measurement outcome, and let r be the requested precision. Write

> **PrecisionLaw(d) ⇔ Physical(d) ∧ ∃g ∈ S, ∀x, ∀y, ∀r ∈ ℕ,**  
> **|g(x,y,r) − Pr<sub>d</sub>(y given x)| ≤ 2<sup>−r</sup>.**

Here g returns a rational number and the quantifiers range over valid finite codes. Appendix A derives exact probabilities, which also satisfy this inequality for every r. Appendix B proves the inequality for continuous evolution under its stated conditions.

## 6. Connection to the Mathematical Totality Predicate

Let QP<sub>D</sub> contain the runs in QP whose procedures belong to D. For the definite-output case the causal coverage premise is

> **∀k [Affects(k,a,h) ⇒ ∃Q ∈ QP<sub>D</sub>, k ∈ Stp(Q)].**

Choose an interaction k affecting a. Coverage gives a run Q containing k. For runs covered by §5, take the method and function of that same procedure. Then

> **∃Q ∈ QP<sub>D</sub>, ∃f ∈ S, [k ∈ Stp(Q) ∧ Obt(m<sub>Q</sub>,f)].**

For an interaction k implementing instruction j, let z specify the relevant case in common input and output coordinates. Write D<sub>k</sub> for the physical relation and T<sub>m</sub> for the instruction relation. Restrict z to admitted inputs of this stage and proposed next records. The update equation in §4 gives the forward direction. Conversely, each admitted input has a physical continuation, and its next record is the unique one prescribed by j. This gives the reverse direction.

> **∀z, [D<sub>k</sub>(z) ⇔ T<sub>m</sub>(j,z)].**

The same operation occurs outside the agent’s accessible reality wherever the dynamics and physical roles agree. For any such process p,

> **D<sub>p</sub>(z) ⇔ D<sub>k</sub>(z) ⇔ T<sub>m</sub>(j,z).**

For a probabilistic process the case can instead specify a claim about its probability law. Transfer of that claim requires agreement of the laws in the same physical roles.

The Mathematical Totality Predicate uses SharedProcesses and FaithfulCaseEncoding to extend this correspondence to every fundamental process and coupling. Applying the result to every naturally occurring process therefore requires coverage of every process and coupling in the specified physical roles. An individual implementing step needs no separate measurement or halt.

## 7. Negation through De Morgan’s laws

For the class premise to fail, some physical procedure in D must lack any method satisfying all the application conditions.

> **¬P1a ⇔ ∃d ∈ D, ∀m, [¬Results(d) ∨ ¬Implementation(d,m)**  
> **∨ ¬E1(m) ∨ ¬E3(m) ∨ ¬E4(m)].**

E2 was derived in §4. Its failure means that some permitted input never produces the required answer by the assigned method in finitely many steps.

The negation of the Turing conclusion is

> **¬P1<sub>Turing</sub> ⇔ ∃d ∈ D, ∀m, ∀f ∈ S,**  
> **[¬Physical(d) ∨ ¬Eff(m) ∨ ¬Obt(m,f) ∨ ¬Performs(d,f)].**

Since §5 derives the conclusion from P0, P1a and CT, contraposition gives

> **¬P1<sub>Turing</sub> ⇒ ¬P0 ∨ ¬P1a ∨ ¬CT.**

## Conclusion

The Physical Configuration Predicate identifies what physically carries the computation. The Physical Finite Predicate supplies finite production of the designated result. The correspondence between physical transitions and operations on paper gives a terminating calculation of that result. The Church–Turing thesis then identifies the function as Turing-computable.

**For every procedure covered by P1a, the physical dynamics perform the same mathematical function that the effective method obtains.**

---

## Appendix A — Quantum computation with exact answers

Consider any finite circuit on n qubits, starting in a basis state x. Allow Hadamard gates, the phase gate diag(1,i), and reversible bit operations such as X, controlled X and Toffoli. Measure in the computational basis at the end. The circuit description includes the wires and gate order. Supply any other reversible bit operation by its finite permutation table. The following calculation applies at every finite width and length.

### A paper procedure for all intermediate amplitudes

Write one pair of signed integers for each n-bit string y. Read the pair as z<sub>y</sub> = a + ib. Start with z<sub>x</sub> = 1, all other entries zero and a counter b<sub>H</sub> = 0. The counter counts Hadamard gates.

| Physical gate | Operation on the paper record |
|---|---|
| Reversible bit operation | Move each entry to the position given by the permutation of basis strings. |
| Phase gate | Multiply each entry whose target bit is 1 by i, taking (a,b) to (−b,a). |
| Hadamard | Pair entries differing only at the target bit, in order 0 then 1. Replace each pair (u,v) simultaneously by (u + v,u − v). Increase b<sub>H</sub> once for the entire gate. |

After each gate the amplitude of y is

> **α<sub>y</sub> = z<sub>y</sub> / √(2<sup>b<sub>H</sub></sup>).**

**Proof.** The formula gives the initial state. A permutation changes the positions and the phase gate multiplies the selected numerators by i. A Hadamard takes the sum and difference and divides each by √2. Increasing the common counter by one supplies exactly that divisor. Induction on the gate list establishes the formula for the whole joint state, including entangled states. ∎

By the [standard basis measurement rule](https://quantum.cloud.ibm.com/learning/en/courses/basics-of-quantum-information/multiple-systems/quantum-information), the probability of y is

> **p(y given circuit and x) = (a² + b²) / 2<sup>b<sub>H</sub></sup>**, where z<sub>y</sub> = a + ib.

The instructions are fixed. Each gate acts on a finite table of 2ⁿ entries using finite integer operations. The number of remaining gates decreases by one at each stage. A person can apply every rule by rote. This proves E1–E4 for one method taking any such circuit, x and y as input and returning the exact rational probability.

### Returning a definite result

For any chosen output register, add the integer weights a² + b² of entries with the same register value. If for each permitted input one value has all the weight, the ideal final measurement returns that value with certainty. The paper procedure finds it by inspecting the integer sums. When the physical procedure has this preparation, transformation and readout, the integer calculation returns exactly its definite answer.

For example, Toffoli leaves the two control bits a and b unchanged and flips a third bit exactly when both controls equal 1. Starting the third bit at zero gives

> **(a,b,0) → (a,b,ab).**

Checking the four possible inputs gives third-bit outputs 0, 0, 0, 1 in order 00, 01, 10, 11. The physical rule fixes the multiplication function across the full bit domain.

### Returning a random record

One Hadamard on input 0 gives numerators (1,1) and probabilities (½,½). A second Hadamard before measurement gives (2,0) with denominator 4 for the probabilities, hence (1,0). The change follows by integer addition and subtraction on paper.

In the first experiment both records are possible for the same preparation. There is no function of that preparation alone whose single value equals both records. The law is exactly computable. The procedure returning the exact rational answer at every requested precision witnesses PrecisionLaw in §5 for systems obeying this circuit law. ∎

## Appendix B — Continuous quantum evolution outside a circuit

Take a finite-dimensional system with a time-independent Hermitian Hamiltonian H, a real duration t and a normalised initial state ψ. The [Schrödinger evolution law](https://ocw.mit.edu/courses/8-321-quantum-theory-i-fall-2017/579cb61c4eaa494b9adb90830d921099_MIT8_321F17_lec8.pdf) gives

> **ψ(t) = exp(A)ψ, where A = −iHt/ℏ.**

Let x range over a decidable family of finite input codes specifying the system data. Suppose one fixed paper-and-pencil algorithm terminates on every valid code and precision request and supplies certified rational enclosures of the real and imaginary parts of all entries of A and ψ to any requested precision. For rational entries it simply supplies the entries themselves. For other entries the enclosures must shrink to zero width as the requested precision increases.

**Task.** Given the system data, a basis index y and an integer r ≥ 0, return a rational number q with

> **|q − Pr(y at t)| ≤ 2<sup>−r</sup>.**

This task has finite output even when the exact probability has an infinite decimal expansion.

### Proof by a terminating calculation

1. Use the first enclosures to obtain rational upper bounds B ≥ 1 for the maximum absolute row sum of A and V ≥ 1 for the largest absolute entry of ψ. For a complex entry, the sum of bounds on its real and imaginary magnitudes suffices.
2. Put δ = 2<sup>−(r+3)</sup>. Increase N from zero until both N + 2 ≥ 2B and 2VB<sup>N+1</sup> / (N+1)! ≤ δ/2.
3. Calculate the y component of the finite sum ψ + Aψ + A²ψ/2! + … + A<sup>N</sup>ψ/N! by rational interval arithmetic. Refine the input enclosures until the real and imaginary output intervals each have width at most δ/2. Take their midpoints as a complex rational z.
4. Return q = |z|².

**Why the search stops.** Multiplication by A increases the largest entry magnitude by at most a factor B. The first omitted term is bounded by VB<sup>N+1</sup> / (N+1)!. Afterwards the ratio of successive bounds is at most B/(N+2) ≤ ½. Thus the omitted tail is at most twice the first bound. These bounds eventually decrease geometrically, so step 2 terminates. The finite sum uses only additions, multiplications and divisions by known positive integers. Refining the finitely many input intervals drives the output widths to zero, so step 3 terminates.

**Why the answer is accurate.** The midpoint error is at most δ/2 in complex magnitude, and the tail adds at most δ/2. Thus |z − α| ≤ δ for the true amplitude α. Since |α| ≤ 1,

> **| |z|² − |α|² | ≤ δ(2 + δ) ≤ 2<sup>−r</sup>.**

This proves computability to every requested precision for the stated class. The calculation needs no assumption that time itself advances in discrete ticks. A physical system following this law has computable probabilities in the precision sense. The calculation gives no general test for exact equality of two real probabilities. ∎

### When approximate probabilities give an exact function

Suppose the final basis measurement has exactly one possible answer per input. For each basis index y, use the procedure above with r = 2. The correct index has probability 1, so its rational approximation is at least ¾. Every other index has probability 0, so its approximation is at most ¼. The finite search for the unique approximation above ½ returns the exact answer. No equality test on real numbers is required.

Thus a continuous transformation can implement a definite computable output even when its intermediate amplitudes have no finite decimal expansion. The search computes the physical answer whenever the physical procedure meets this specification. ∎

## Sources

- A. M. Turing, [On Computable Numbers, with an Application to the Entscheidungsproblem](https://cs.stanford.edu/people/trevisan/cs172-07/turing36.pdf), §§1 and 9. The machine description and the analysis of human calculation.
- Stanford Encyclopedia of Philosophy, [The Church–Turing Thesis](https://plato.stanford.edu/entries/church-turing/), §§1, 1.2 and 7.2. The four criteria, their formalisation and the scope of human calculation.
- IBM Quantum Learning, [Single systems](https://quantum.cloud.ibm.com/learning/en/courses/basics-of-quantum-information/single-systems/quantum-information) and [Multiple systems](https://quantum.cloud.ibm.com/learning/en/courses/basics-of-quantum-information/multiple-systems/quantum-information). Gate actions and standard basis measurement.
- MIT OpenCourseWare, [Quantum Theory I, Lecture 8](https://ocw.mit.edu/courses/8-321-quantum-theory-i-fall-2017/579cb61c4eaa494b9adb90830d921099_MIT8_321F17_lec8.pdf). Evolution for a time-independent Hamiltonian.
- Pablo Arrighi and Gilles Dowek, [The physical Church–Turing thesis and the principles of quantum theory](https://arxiv.org/abs/1102.1612). A separate treatment of the physical assumptions used to obtain computability results.
