# P1-TURING-PREDICATE
## Premise 1: Turing's Effective-Method Predicate Applied to Quantum Mechanics

This file states the first part of Premise 1 as mathematical predicates, explains what each one says, and then applies De Morgan's law to show exactly what would have to be true for P1 to fail.

It covers only the Turing-predicate step: naturally occurring quantum processes meet the four conditions for an effective method (SEP, Church-Turing Thesis, section 1.2), so by Turing's licence they obtain Turing-computable functions and are mathematical objects. The arithmetic identification and the closed-system argument are separate and are not in this file.

1. What this file argues, in plain language

Everything is physical. There is no abstract category.

So Turing's machine, its symbols, its instructions and its steps are physical things, and his effective-method predicate is a predicate about physical things.

Every physical interaction is finite. It takes place in a finite region, involves a finite constituent of the field, and involves a finite configuration, finitely many instructions and finitely many symbols. The argument does not say that reality, space, the universe, or the total number of interactions is finite. The total is unbounded: after any interaction another is possible.

A human could in principle idealize each such transition with finitely many marks.

Quantum mechanics is mechanical: the law is fixed in advance and no insight is needed at any step.

So naturally occurring quantum processes, each a run of finite interactions from an initial configuration to a result, meet Turing's four conditions. This holds for the whole class by what a quantum process is, not by checking each process one at a time.

By the replacement licensed in SEP section 1.2, a method meeting the four conditions obtains a function in S, the Turing-computable functions.

Since nothing is abstract, a physical process whose function is Turing-computable is a mathematical object, with no category error.

2. Imported predicates

Physical and Finite are defined in the two predicate repositories and are used here as given, not redefined:

The Physical Finite Predicate

The Physical Configuration Predicate

Finite is applied here at the level of the interaction, never to reality as a whole.

3. Notation

Symbol| Meaning
Int| the set of physical interactions; k ∈ Int
QP| the set of naturally occurring quantum processes. Each Q ∈ QP is one run: a sequence of interactions from an initial configuration to a result
Stp(Q)| the interactions (steps) that make up Q; Stp(Q) ⊆ Int
Conf(k)| the configurations involved in interaction k
Reg(k)| the region in which interaction k occurs
Act(k)| what interacts in k
Law(k)| the law governing k
I(k)| the instructions applied at k (the configurations it involves plus the fixed law that transitions them)
I(Q)| the instructions of Q, which is the union of I(k) over the steps of Q
Sym(t)| the symbols that express instruction t
Res(Q)| the result of Q
S| the set of Turing-computable functions
Obt(m, f)| method m obtains the values of function f

Logical symbols: ∀ (for all), ∃ (there exists), ⇔ (if and only if), ⇒ (implies), ∧ (and), ∨ (or), ¬ (not), ∈ (member of), ⊆ (subset of).

4. The predicates

4.1 Ground: no abstract category

A0 ⇔ ∀x ∈ Reality: Physical(x)

Everything in reality is physical, so the abstract category is empty. Symbols, instructions, configurations, derivations and proofs are all physical configurations under a description, with meaning fixed by physical role. This is the PSA. It means Turing's predicate is a predicate about physical things because there is nothing else for it to apply to.

4.2 Every physical interaction is finite

Bnd(k) ⇔ [Physical(Reg(k))] ∧ [Finite(Reg(k))] ∧ [Finite(Act(k))] ∧ [Act(k) ⊆ Reg(k)]

FI(k)  ⇔ [Physical(k)] ∧ [Bnd(k)]
         ∧ [Finite(Conf(k)) ∧ ∀c ∈ Conf(k): Physical(c)]
         ∧ [Finite(I(k)) ∧ ∀t ∈ I(k): Physical(t) ∧ Finite(Sym(t))]

FIN    ⇔ ∀k ∈ Int: FI(k)

FI(k) says that one interaction happens in a finite physical region, the thing that interacts is finite and stays within that region, the configurations involved are finitely many and physical, and the instructions applied are finitely many, physical, and expressed in finitely many symbols. Only a finite constituent of the field performs the interaction. The infinite whole of the field does not.

FIN says this holds for every interaction. This is the Physical Finite Predicate applied to interactions.

What is not asserted. No predicate in this file says Finite(Reality), Finite(Int), Finite(space) or Finite(universe). Finiteness attaches to each interaction, not to the collection of them. The total is unbounded:

Unb ⇔ ∀k ∈ Int: ∃k′ ∈ Int: Follows(k, k′)

Finite per interaction and unbounded in total are compatible. A Turing machine has the same structure: every step is finite and the run time is unbounded.

Note on the word "local". Bnd means only that the interaction occurs in a finite region, which is where the interacting thing is. It is not a claim about quantum non-locality. Spread-out and entangled waves are untouched: the interaction event still happens at a finite place with a finite constituent.

4.3 Turing's four conditions

Condition 1: a finite number of exact instructions, each expressed by a finite number of symbols.

E1(Q) ⇔ ∀k ∈ Stp(Q): FI(k)

Every step of Q is a finite interaction, so every step has finitely many instructions, each in finitely many symbols. The instruction set of the whole run, I(Q), is a union of finite sets over finitely many steps (E2), so it is finite as a consequence and is not assumed.

Why it holds for quantum processes: configurations such as spin up or down, a photon's polarization, a low or high energy level, and the vacuum are discrete. A continuous amplitude is one physical magnitude, one fact about the system at that place, so it is one symbol. The transitions between configurations are fixed by physical law, and the configurations together with the fixed laws are the instructions. The vacuum configuration |0⟩ is a finite instruction.

Condition 2: the result is produced in a finite number of steps.

E2(Q) ⇔ [Finite(Stp(Q))]
        ∧ [∃h ∈ Stp(Q): Halt(h)]
        ∧ [Physical(Res(Q)) ∧ Finite(Res(Q))]

This condition is about one run: Q has finitely many steps, there is a halting step, and the result is a finite physical outcome. It is Turing's own condition for a computation and says nothing about how many interactions reality contains in total.

Why it holds: any physical evolution can be modeled as a finite sequence of discrete interactions (a quantum circuit of unitary gates). Each transition counts as 0 or 1 steps, and 0 and 1 are finite. The measurement event is the halt and yields a definite physical outcome. The condition requires a result in finitely many steps. It does not require determinism: a probability distribution describes the ensemble, but any single physical run yields a definite result.

Condition 3: it can in principle be carried out by a human with paper and pencil.

E3(Q) ⇔ ∀k ∈ Stp(Q): ∃σ: Physical(σ) ∧ Finite(σ) ∧ Rep(σ, k)

Every step can be represented by some finite physical inscription σ. This follows from FI(k): a finite interaction has a finite representation. It is what Turing did with his tape machine, itself an idealization of physical markings. The condition does not require the human to physically enact the process. It requires that the method of obtaining the successive values can be carried out with paper and pencil.

Condition 4: it requires no insight, intuition or ingenuity.

E4(Q) ⇔ ∀k ∈ Stp(Q): [Fixed(Law(k))] ∧ [Physical(Law(k))]

Every step is governed by a law that is fixed in advance and physical. Once the physical laws are given, the process proceeds mechanically.

4.4 Effective method and the class claim

Eff(Q) ⇔ E1(Q) ∧ E2(Q) ∧ E3(Q) ∧ E4(Q)

P1a ⇔ ∀Q ∈ QP: Eff(Q)

P1a is the class claim. It is not proved by enumerating quantum processes, which is impossible. It follows from what a quantum process is: a run of interactions (Stp(Q) ⊆ Int) under a fixed law. FIN gives E1 and E3, the fixed law gives E4, and Q being one run to a result gives E2. That is the method Turing used. He did not enumerate every computation. He analyzed the structure of computation and generalized.

4.5 Turing's licence and the mathematical object

CT ⇔ ∀m ∀f: [Eff(m) ∧ Obt(m, f)] ⇒ f ∈ S

Math(x) ⇔ [Physical(x)] ∧ [∃f ∈ S: Obt(x, f)]

CT is the replacement licensed in SEP section 1.2: the informal claim "there is an effective method for obtaining the values of f" may be replaced by the formal claim "f is a member of S" once the method satisfies the four conditions.

Math(x) says that a physical thing that obtains a Turing-computable function is a mathematical object. Because A0 makes the abstract category empty, there is no category error in a physical process being a mathematical object.

4.6 P1 as one predicate

P1 ⇔ A0 ∧ FIN ∧ P1a ∧ CT ∧ [∀Q ∈ QP: Math(Q)]

Conclusion: the foundational structure of quantum mechanics is mathematical.

5. Clarifications on the physical reading

Symbols and digits. A symbol here is the physical configuration itself. An amplitude is one physical magnitude, one fact about the system, so it is one symbol. Decimal digits are not part of the magnitude. They are produced by a finite physical brain describing the magnitude, and that description is itself a physical configuration standing in a tracking relation to what it describes. So the count of symbols in a configuration never includes digits.

Entanglement. Entanglement is produced by bounded interactions: direct coupling, a single source event such as a decay or down-conversion, or entanglement swapping, which is a chain of bounded interactions. An entangled pair is one joint finite configuration, and acting on one half is itself a bounded interaction that changes that one joint configuration. So entanglement creates no exception to FI.

Finite per interaction, unbounded in total. FI is a property of each interaction. The cardinality of the universe, or whether space is infinite, does not set the number of steps in any individual run.

6. De Morgan: what would have to be true for P1 to fail

The negation of an AND is an OR, and the negation of a ∀ is an ∃. So P1 fails if any one of the following holds:

¬P1 ⇔ ¬A0
     ∨ ∃k ∈ Int: ¬FI(k)
     ∨ ∃Q ∈ QP: ¬E2(Q)
     ∨ ∃Q ∈ QP: ¬E3(Q)
     ∨ ∃Q ∈ QP: ¬E4(Q)
     ∨ ¬CT

¬E1 is covered by the second line, because E1 is FI applied to the steps of Q, and FIN is FI applied to every interaction.

Each failed condition unpacks into its own OR:

¬FI(k) ⇔ ¬Physical(k)
         ∨ ¬Finite(Reg(k)) ∨ ¬Finite(Act(k)) ∨ Act(k) ⊄ Reg(k)
         ∨ ¬Finite(Conf(k)) ∨ ∃c ∈ Conf(k): ¬Physical(c)
         ∨ ¬Finite(I(k)) ∨ ∃t ∈ I(k): [¬Physical(t) ∨ ¬Finite(Sym(t))]

¬E2(Q) ⇔ ¬Finite(Stp(Q))
         ∨ ¬∃h ∈ Stp(Q): Halt(h)
         ∨ ¬Physical(Res(Q)) ∨ ¬Finite(Res(Q))

¬E3(Q) ⇔ ∃k ∈ Stp(Q): ¬∃σ: Physical(σ) ∧ Finite(σ) ∧ Rep(σ, k)

¬E4(Q) ⇔ ∃k ∈ Stp(Q): [¬Fixed(Law(k)) ∨ ¬Physical(Law(k))]

What a critic would have to produce

To make P1 fail, show...| Blocked by
Something non-physical exists (¬A0)| The PSA: symbols, configurations, instructions and ideas are physical; nothing is abstract
One interaction in an infinite region, with an infinite acting thing, infinitely many configurations or instructions, or a symbol needing infinitely many marks (¬FI)| The Physical Finite Predicate: every physical interaction is finite, and only a finite constituent of the field interacts
One run with infinitely many steps, with no halt, or with an infinite result (¬E2)| Each run is a finite sequence of finite interactions ending in a measurement event
One step that cannot be represented by finitely many physical marks (¬E3)| Turing's own idealization of physical markings; each interaction is finite, so its representation is finite
One step that runs on a law that is not fixed in advance (¬E4)| Quantum mechanics is mechanical: the law is fixed and no insight is needed
A method meeting all four conditions that still obtains a non-Turing-computable function (¬CT)| Not proved in this file. It is the Church-Turing replacement, inherited from SEP section 1.2

Because the ∀ becomes ∃, a critic needs only one counterexample. For the finiteness disjunct that means one actual interaction that is infinite. The class claim answers this by structure.

What does not count as a counterexample

- The universe, or space, being infinite.
- The total number of interactions being unbounded.
- An interaction involving an entangled or spread-out wave, since the interaction event is still bounded.
- A mathematical description of a magnitude needing infinitely many digits, since digits belong to the description and not to the magnitude.

FIN makes no claim about any of these.

¬CT is different in kind from the other disjuncts. The others are claims about interactions and runs that the argument addresses directly. CT is Turing's licence, which P1 uses rather than proves, so it is the one place where the argument rests on the Church-Turing thesis itself.

7. Summary

P1 is a conjunction: everything is physical, every physical interaction is finite, every quantum process is an effective method, Turing's licence applies, and so every quantum process is a mathematical object.

Finiteness attaches to each interaction. The total number of interactions is unbounded.

P1 is falsified only by a counterexample to one conjunct: something non-physical, a single infinite or unfixed interaction, a run that never halts, or a failure of the Church-Turing replacement.

Everything except CT is grounded in the two imported predicates, Physical and Finite.
