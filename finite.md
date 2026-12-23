# The Physical Finite Predicate

## Scope & "Local" Clarification

**Reality & Decoherence Boundary:** Measurement may supply the stopping condition for a calculation when a specified record is produced. An intermediate operation can be complete before that record exists. The surrounding system can continue to evolve.

**"Local" Meaning:** The relevant interactions take place within bounded spatial neighbourhoods, with successive interactions connected through their physical surroundings. This definition concerns the region of interaction. It does not require an entire field to fit inside that region.

Evaluate a physical result x relative to specified starting conditions, a physical scale and a criterion for when the result has been produced. The starting conditions may include the output of an earlier interaction. This allows the present operation to be examined without assuming that the entire history of the universe has a first step.

---

## Predicate

P(x) holds if and only if x is a finite physical result produced by finite local means from the specified inputs.

**P(x) ⇔ [FinitePhysicalResult(x)] ∧ [FiniteProduction(x)] ∧ [∀s ∈ S(x): FiniteLocalProduction(s)] ∧ [∀t ∈ T(x): FiniteLocalProduction(t)]**

### Where:

**FiniteLocalProduction(c) ⇔ [FiniteProcedure(c) ∨ SeparateDiscreteLocalProduction(c)] ∧ ¬RequiresInfiniteWhole(c)**

- **x** = the physical configuration or result being examined.
- **S(x)** = all state occurrences involved in producing x from the specified inputs.
- **T(x)** = all transition occurrences involved in producing x from the specified inputs.
- **c** = an individual state occurrence or transition.
- **FinitePhysicalResult(x)** = the result is physical and finite under the stated criterion.
- **FiniteProduction(x)** = producing x from the specified inputs requires only finitely many elementary physical operations in total. The surrounding process may continue indefinitely.
- **FiniteProcedure(c)** = the specified inputs yield c through finitely many local physical operations.
- **SeparateDiscreteLocalProduction(c)** = finitely many discrete physical parts produce c through finitely many local interactions. Their operations may occur in parallel.
- **RequiresInfiniteWhole(c)** = producing c requires an infinite structure to act as one indivisible physical cause.

---

## Individual Interactions and Their Collection

Each interaction is a distinct physical occurrence. Its place in an indefinitely continuing sequence does not, by itself, make that interaction infinite.

Consider a succession of physical state transitions.

**s₀ → s₁ → s₂ → s₃ → …**

The transition from sᵢ to sᵢ₊₁ is labelled kᵢ. Each kᵢ is a distinct occurrence with an input state sᵢ and a resulting state sᵢ₊₁.

The production of sᵢ₊₁ completes the specified transition. That state can immediately become the input to kᵢ₊₁. Two occurrences remain distinct even if they apply the same rule or return the system to a previously occupied state.

Where the physical dynamics implement a specified transformation Fᵢ across its allowed inputs, the interaction performs one application of that operation.

**sᵢ₊₁ = Fᵢ(sᵢ)**

For the purpose of computing the next state, this application can be treated as a complete one-step computation if the rule is effectively executable and the next state is the designated output. The same application can also be one step of a longer computation.

**Completion of the individual transition and termination of the entire sequence are separate claims.**

Neither a final transition nor a measurement after every step is required to distinguish the individual operations.

---

## What Follows About Finiteness?

Suppose nᵢ counts the elementary operations required for transition kᵢ. If each nᵢ is finite, then every finite prefix has a finite operation count.

**∀N ∈ ℕ: ∑(i = 0 to N − 1) nᵢ < ∞**

This follows because each prefix contains finitely many finite counts. For example, if every transition takes one operation, the first N transitions take N operations. The sequence as a whole can still be infinite.

This is why the predicate checks both the individual transitions and the production of the chosen result. A result reached after a finite prefix needs no final step of the entire sequence.

An infinite mathematical description or collection of modes does not automatically make P(x) false. An infinite mathematical description can coexist with a finite physical procedure producing a finite result.

---

## When the Predicate Fails

By De Morgan's laws the negation is

**¬P(x) ⇔ [¬FinitePhysicalResult(x)] ∨ [¬FiniteProduction(x)] ∨ [∃s ∈ S(x): ¬FiniteLocalProduction(s)] ∨ [∃t ∈ T(x): ¬FiniteLocalProduction(t)]**

An individual occurrence fails the local test if it requires an infinite whole acting indivisibly, or if neither permitted form of finite production applies.

---

## Evidence in Physical Reality

### Locality, Finite Regions, and Finite Information (GR + Standard Model + Entropy Bounds)

Local coupling specifies where a physical interaction takes place. Interactions occur through the physical configurations present within the relevant region.

For systems satisfying its assumptions, the Bekenstein bound constrains entropy in terms of energy and size. The covariant entropy bound concerns appropriate light-sheets.

See [Bousso, Light-sheets and Bekenstein's bound](https://arxiv.org/abs/hep-th/0210295).

### Casimir Force

An infinite mode expansion in a calculation does not show that nature executes an infinite sequence of additions. The Casimir force can also be calculated through interactions between charges and currents.

### Vacuum Field Modes

Field modes can extend across a region, and different choices of modes can describe the same field. The physical interactions occur through the relevant local couplings of the field.

An infinite mathematical representation does not automatically require an infinite whole acting as one indivisible physical cause.

See [Rodríguez-Vázquez et al. on local and global modes](https://arxiv.org/abs/1403.0073) and [Jaffe, The Casimir Effect and the Quantum Vacuum](https://arxiv.org/abs/hep-th/0503158).

### Decoherence and Records

Environmental decoherence helps explain suppression of interference between alternatives. A record can serve as the endpoint specified for a run without making every physical interaction a measurement.

See [Schlosshauer, Decoherence, the measurement problem, and interpretations of quantum mechanics](https://arxiv.org/abs/quant-ph/0312059).

---

## Connection to P1

The individual-interaction condition applies when evaluating a physical transition rule.

The full Physical Finite Predicate applies when evaluating whether a particular physical result was produced through finitely many physical operations.

Each individual operation can be completed within a larger sequence of operations, even when that surrounding sequence continues indefinitely.

**The finiteness of an individual physical computation is independent of whether the totality of physical reality is finite or infinite.**
