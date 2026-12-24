# P1 — The Quantum Computing Predicate

## Mathematical Operations Instantiated in Reality

The Turing Predicate establishes, under P1, that the relevant quantum processes within a conscious agent's physically accessible reality implement Turing-computable mathematical functions.

The Quantum Computing Predicate identifies **which mathematical operations those physical processes perform through their natural dynamics.**

The mathematical operations examined here are those used in Peano arithmetic. The purpose of this predicate is to establish their physical implementation through quantum processes.

This predicate takes the following predicates as given:

- **The Physical Configuration Predicate**
- **The Physical Finite Predicate**
- **The Turing Predicate**

---

## 1. The Physical Identity of Mathematical Operations

When a quantum computer performs a mathematical operation, that operation already occurs in physical reality.

The physical configurations supply the inputs. The physical dynamics execute the transformation. The resulting physical configurations carry the output.

The mathematical operation is performed through the natural behaviour of the physical system.

Under the Physical Configuration Predicate, the entire computation consists of physical configurations and physical configuration-to-configuration transitions.

The physical process executing the mathematical operation and the computation itself are the same physical occurrence under their specified physical roles.

This follows from the law of identity.

> **A = A**

Wherever the same physical dynamics occur with the same physical input and output roles, the same mathematical operation occurs.

The presence of a quantum computer, human observer or artificial machine does not determine the mathematical identity of the operation. Its physical transformation determines which operation it performs.

---

## 2. The Predicate

### Definitions

- **Q** = an individual quantum computation or interaction.
- **C** = a physically operating quantum computing system.
- **R** = a physical system being evaluated.
- **f** = the mathematical function being performed.
- **QC(C)** = C is a physically operating quantum computer.
- **Physical(C)** = C satisfies the Physical Configuration Predicate.
- **Performs(C,f)** = the physical dynamics of C implement the mathematical function f.
- **Occurs(f)** = the mathematical operation f physically occurs in reality.

The occurrence of a mathematical operation in physical reality is defined by

> **Occurs(f) ⇔ ∃C [Physical(C) ∧ Performs(C,f)]**

### The Quantum Computing Predicate

> **P1_QC ⇔ ∀f [(∃C [QC(C) ∧ Performs(C,f)]) ⇒ Occurs(f)]**

### Proof

Suppose a quantum computer C performs a mathematical operation f.

By definition, the quantum computer is a physical system.

> QC(C) ⇒ Physical(C)

Therefore,

> QC(C) ∧ Performs(C,f)
>
> ⇒ Physical(C) ∧ Performs(C,f)

Consequently,

> **Occurs(f)**

The physical process executing the computation establishes the physical occurrence of the mathematical operation.

**∎**

---

## 3. Identifying the Mathematical Function Performed

Let X be the input domain, Y the output domain and f : X → Y the mathematical function being examined.

### Definitions

- **E<sub>C</sub>(x)** = the physical configuration encoding input x.
- **U<sub>C</sub>** = the physical unitary evolution of the quantum system.
- **D<sub>C</sub>** = the physical readout of the resulting configuration.

The input and output roles are fixed by the physical configurations and their couplings.

A physical system performs the mathematical function f if and only if

> **Performs(C,f) ⇔ ∀x ∈ X, D<sub>C</sub>(U<sub>C</sub>E<sub>C</sub>(x)) = f(x)**

The physical evolution produces the transformation identified by the mathematical function.

A human observer does not produce the arithmetic result by observing it. The result is already physically carried by the resulting configuration.

A subsequent physical interaction can use that configuration directly as its input.

Under the Turing Predicate, the relevant effective methods implement mathematical functions. The present predicate identifies those functions through the physical transformations they perform.

---

## 4. The Same Mathematical Operation Outside Quantum Computers

Quantum computers operate through the physical dynamics of quantum mechanics.

Those same quantum mechanical dynamics also occur naturally outside quantum computers.

Where the relevant physical transformations and physical roles are identical, the mathematical operation performed is identical.

Let R be a physical system occurring outside a quantum computer.

Let V be a reversible correspondence between the relevant physical configurations of C and R, preserving their physical input and output roles.

### Identity of Physical Dynamics

> **SameDynamics(C,R,V) ⇔**
>
> E<sub>R</sub> = VE<sub>C</sub>  
> ∧ U<sub>R</sub>V = VU<sub>C</sub>  
> ∧ D<sub>R</sub>V = D<sub>C</sub>

Where:

- **E<sub>R</sub> = VE<sub>C</sub>** establishes corresponding physical inputs.
- **U<sub>R</sub>V = VU<sub>C</sub>** establishes corresponding physical transformations.
- **D<sub>R</sub>V = D<sub>C</sub>** establishes corresponding physical outputs.

The resulting implication is

> **Performs(C,f) ∧ SameDynamics(C,R,V) ⇒ Performs(R,f)**

### Proof

For every permitted input x,

> D<sub>R</sub>(U<sub>R</sub>E<sub>R</sub>(x))  
> = D<sub>R</sub>(U<sub>R</sub>VE<sub>C</sub>(x))  
> = D<sub>R</sub>(VU<sub>C</sub>E<sub>C</sub>(x))  
> = D<sub>C</sub>(U<sub>C</sub>E<sub>C</sub>(x))  
> = f(x)

Therefore,

> **Performs(R,f)**

Since the physical dynamics perform the same transformation across the corresponding inputs and outputs, the same mathematical operation occurs.

**∎**

### Physical Consequence

The mathematical operation retains its identity wherever its implementing physical dynamics occur under the same physical roles.

**This applies independently of whether the physical process occurs inside a quantum computer, within a naturally occurring quantum system or without a conscious observer.**

---

## 5. The Mathematical Operations of Peano Arithmetic

The arithmetic operations examined in this predicate are those underlying Peano arithmetic, together with their associated operations.

| Quantum Mechanical Operation | Arithmetic Operation |
|---|---|
| Vacuum occupation state | Zero |
| Creation acting on a definite occupation state | Successor |
| Annihilation acting on a positive definite occupation state | Predecessor |
| Quantum addition dynamics acting across superposed inputs | Addition |
| Products of number observables on tensor-product states | Multiplication of occupation numbers |
| Repeated application of unitary evolution | Iteration |

These operations are identified through the mathematical transformations physically performed by the corresponding quantum processes.

---

## 6. Zero

The vacuum state of a bosonic mode possesses an occupation number of zero.

Let N be the number operator.

> N|n⟩ = n|n⟩

For the vacuum state,

> N|0⟩ = 0|0⟩

The occupation number of the vacuum therefore physically realises the numerical value zero.

> **Z = 0**

The physical configuration supplies the initial numerical value from which successive occupation numbers can be obtained.

---

## 7. Successor

The creation operator acts upon a definite bosonic occupation state according to

> â†|n⟩ = √(n + 1) |n + 1⟩

Following successful creation, the resulting occupation number is

> n → n + 1

The corresponding mathematical function is

> **S(n) = n + 1**

The occupation number physically increases by one through the quantum process.

Repeated successful creation produces the succession

> 0 → 1 → 2 → 3 → ⋯

Each individual occurrence implements the successor transformation of the occupation number.

---

## 8. Predecessor

The annihilation operator acts upon a positive definite occupation state according to

> â|n⟩ = √n |n − 1⟩,  n > 0

Following successful annihilation, the resulting occupation number is

> n → n − 1

The corresponding mathematical function is

> **P(n) = n − 1,  n > 0**

The physical process decreases the occupation number by one.

At the vacuum state,

> â|0⟩ = 0

The creation and annihilation operations therefore supply the successor and predecessor transformations of their respective occupation numbers.

Arithmetic addition and subtraction of individual quanta of motion have also been experimentally implemented through controlled quantum interactions.

See [Um et al., Realization of Near-Deterministic Arithmetic Operations and Quantum State Engineering](https://arxiv.org/abs/1506.07268).

---

## 9. Addition

Addition occurs within quantum mechanics through the addition of state vectors, the addition of physical observables and quantum dynamics implementing arithmetic addition.

### Superposition

Quantum superposition satisfies

> |ψ⟩ = α|ψ₁⟩ + β|ψ₂⟩

The mathematical operation of vector addition occurs within the linear structure of quantum mechanics.

### Addition of Occupation Numbers

Consider two physical modes with definite occupation numbers a and b.

> |a,b⟩ = |a⟩ ⊗ |b⟩

The total number operator is

> N<sub>total</sub> = N<sub>A</sub> ⊗ I + I ⊗ N<sub>B</sub>

Applying this operator gives

> N<sub>total</sub>|a,b⟩  
> = (N<sub>A</sub> ⊗ I + I ⊗ N<sub>B</sub>)|a,b⟩  
> = (a + b)|a,b⟩

The resulting total occupation number is

> **A(a,b) = a + b**

For example,

> a = 2,  b = 3

Therefore,

> N<sub>total</sub>|2,3⟩ = 5|2,3⟩

The combined physical configuration possesses a total occupation number of five.

### Arithmetic Addition in Quantum Computing

A quantum addition operation physically implements

> U<sub>+</sub>|a,b,0⟩ = |a,b,a + b⟩

For example,

> U<sub>+</sub>|2,3,0⟩ = |2,3,5⟩

The physical evolution places the arithmetic result into the output register.

For nonnegative n-bit inputs, an (n + 1)-bit output register accommodates the largest possible sum.

A reversible implementation is

> U<sub>+</sub>|a,b,z⟩ = |a,b,(z + a + b) mod 2<sup>n+1</sup>⟩

With the output register initially set to zero,

> U<sub>+</sub>|a,b,0⟩ = |a,b,a + b⟩

### Addition Across Superposition

By linearity, the same physical addition operation acts across a superposition of inputs.

> U<sub>+</sub> ∑<sub>a,b</sub> α<sub>ab</sub>|a,b,0⟩  
> = ∑<sub>a,b</sub> α<sub>ab</sub>|a,b,a + b⟩

The physical dynamics implement the arithmetic operation across the corresponding components of the superposition.

Wherever these same dynamics occur with the same physical input and output roles, Section 4 establishes that the same mathematical operation occurs.

---

## 10. Multiplication

Multiplication occurs within quantum mechanics through the mathematical structure of tensor products and through quantum dynamics implementing arithmetic multiplication.

Consider two physical modes with definite occupation numbers a and b.

> |a,b⟩ = |a⟩ ⊗ |b⟩

Applying the tensor product of the corresponding number operators gives

> (N<sub>A</sub> ⊗ N<sub>B</sub>)|a,b⟩  
> = (N<sub>A</sub>|a⟩) ⊗ (N<sub>B</sub>|b⟩)  
> = (a|a⟩) ⊗ (b|b⟩)  
> = ab|a,b⟩

The resulting eigenvalue is

> **M(a,b) = ab**

For example,

> (N<sub>A</sub> ⊗ N<sub>B</sub>)|2,3⟩ = 6|2,3⟩

### Arithmetic Multiplication in Quantum Computing

A quantum multiplication operation can physically implement

> U<sub>×</sub>|a,b,0⟩ = |a,b,ab⟩

For example,

> U<sub>×</sub>|2,3,0⟩ = |2,3,6⟩

For nonnegative n-bit inputs, a 2n-bit output register accommodates the largest possible product.

A reversible implementation is

> U<sub>×</sub>|a,b,z⟩ = |a,b,(z + ab) mod 2<sup>2n</sup>⟩

With the output register initially set to zero,

> U<sub>×</sub>|a,b,0⟩ = |a,b,ab⟩

By linearity,

> U<sub>×</sub> ∑<sub>a,b</sub> α<sub>ab</sub>|a,b,0⟩  
> = ∑<sub>a,b</sub> α<sub>ab</sub>|a,b,ab⟩

The physical evolution produces the multiplication result across the corresponding components of the superposition.

---

## 11. Iteration

Let U be a unitary operation implementing the successor transformation over the relevant numerical range.

> U|n⟩ = |n + 1⟩

Repeated application gives

> U²|n⟩ = |n + 2⟩

> U³|n⟩ = |n + 3⟩

More generally, wherever the register accommodates the resulting value,

> **Uᵏ|n⟩ = |n + k⟩**

Each application of the operation constitutes an individual physical transition under the Physical Finite Predicate.

The resulting sequence is

> s₀ → s₁ → s₂ → ⋯ → sₖ

Each transition implements

> sᵢ₊₁ = U(sᵢ)

Consequently,

> sₖ = Uᵏ(s₀)

The physical system therefore implements repeated application of a mathematical operation through successive physical state transitions.

---

## 12. The Arithmetic Relationships

The mathematical operations identified above possess the following relationships.

### Successor

> **S(n) = n + 1**

### Predecessor

> **P(S(n)) = n**

### Addition

> A(a,0) = a

> A(a,S(b)) = S(A(a,b))

### Multiplication

> M(a,0) = 0

> M(a,S(b)) = A(M(a,b),a)

### Iteration

> Sᵏ(a) = a + k

Addition can therefore be implemented through repeated successor operations.

> **A(a,b) = Sᵇ(a)**

Multiplication can be implemented through repeated addition.

Let

> F<sub>a</sub>(x) = x + a

Then

> **M(a,b) = F<sub>a</sub><sup>b</sup>(0)**

For example,

> 3 × 4 = 0 + 3 + 3 + 3 + 3 = 12

The same arithmetic result can be obtained through successive physical applications of the corresponding mathematical operation.

---

## 13. The Arithmetic Operations of Peano Arithmetic

Let

> 𝒜ₙ = {0, 1, …, 2ⁿ − 1}

Let 𝒪ₙ contain the arithmetic operations examined in this predicate, restricted to the corresponding permitted inputs and supplied with sufficient output capacity.

| Arithmetic Operation | Mathematical Function | Output Capacity |
|---|---|---|
| Zero | Z(a) = 0 | 1 bit |
| Successor | S(a) = a + 1 | n + 1 bits |
| Predecessor | P(a) = a − 1, a > 0 | n bits |
| Addition | A(a,b) = a + b | n + 1 bits |
| Multiplication | M(a,b) = ab | 2n bits |
| Iteration of successor | Sᵏ(a) = a + k | n + 1 bits |

Let C ≼ R mean that C is a physical system contained within R.

The arithmetic-operation condition of the Quantum Computing Predicate is

> **ArithmeticOps(R,n) ⇔ ∀f ∈ 𝒪ₙ, ∃C ≼ R, Performs(C,f)**

The corresponding condition across every finite input width is

> **ArithmeticOps(R) ⇔ ∀n ≥ 1, ArithmeticOps(R,n)**

This expresses the physical availability of the mathematical operations of zero, successor, addition and multiplication, together with predecessor and iteration, across the specified numerical domains.

Each individual implementation operates through physical configurations and physical state transitions.

**The focus of this predicate is the arithmetic operations themselves and their physical realisation.**

---

## 14. Negation Through De Morgan's Laws

### Negation of Physical Occurrence

> **¬Occurs(f) ⇔ ∀C [¬Physical(C) ∨ ¬Performs(C,f)]**

### Negation of the Quantum Computing Predicate

> **¬P1_QC ⇔ ∃f [(∃C [QC(C) ∧ Performs(C,f)]) ∧ ¬Occurs(f)]**

For the Quantum Computing Predicate to be false, there must exist a mathematical operation performed by a physically operating quantum computer that does not physically occur in reality.

### Negation of Physical Implementation

> **¬Performs(C,f) ⇔ ∃x ∈ X, D<sub>C</sub>(U<sub>C</sub>E<sub>C</sub>(x)) ≠ f(x)**

### Negation of the Identity of Physical Dynamics

> **¬SameDynamics(C,R,V) ⇔**
>
> E<sub>R</sub> ≠ VE<sub>C</sub>  
> ∨ U<sub>R</sub>V ≠ VU<sub>C</sub>  
> ∨ D<sub>R</sub>V ≠ D<sub>C</sub>

### Negation of the Arithmetic Operations Condition

> **¬ArithmeticOps(R,n) ⇔ ∃f ∈ 𝒪ₙ, ∀C ≼ R, ¬Performs(C,f)**

Across every finite input width,

> **¬ArithmeticOps(R) ⇔ ∃n ≥ 1, ¬ArithmeticOps(R,n)**

---

## 15. Connection to the Turing Predicate

The Turing Predicate establishes, under P1's premises, that the relevant quantum processes implement Turing-computable mathematical functions.

The Quantum Computing Predicate identifies the particular mathematical functions those physical dynamics perform.

The relationship between the two predicates is as follows.

1. **The Turing Predicate** establishes the mathematical character of the relevant effective physical processes.

2. **The Quantum Computing Predicate** identifies the arithmetic transformations performed by those processes.

3. **The Physical Configuration Predicate** identifies their implementation as physical configurations and transitions.

4. **The Physical Finite Predicate** establishes the conditions under which each individual operation is physically completed through finite means.

5. **The identity of physical dynamics** establishes that the same mathematical operation occurs wherever the corresponding physical transformation and physical roles are realised.

---

## Conclusion

The mathematical operations used in quantum computing are physically performed through quantum mechanical dynamics.

Under the Physical Configuration Predicate, the physical evolution performing a mathematical operation and the execution of that operation are the same physical occurrence.

Wherever those same physical dynamics occur with the same physical input and output roles, they perform the same mathematical operation, independently of whether they occur inside a quantum computer or outside one.

**The Turing Predicate establishes the mathematical character of the relevant physical processes. The Quantum Computing Predicate establishes which mathematical operations those processes perform.**

**Reality physically instantiates the same fundamental arithmetic operations used in Peano arithmetic, including zero, successor, addition and multiplication, together with their associated operations of predecessor and iteration.**

---

## Sources

- V. Vedral, A. Barenco and A. Ekert, [Quantum Networks for Elementary Arithmetic Operations](https://arxiv.org/abs/quant-ph/9511018).

- T. G. Draper, [Addition on a Quantum Computer](https://arxiv.org/abs/quant-ph/0008033).

- Y. Tsurukame and M. Kitagawa, [NMR Experiments on In-Place Addition Circuits Using Quantum Fourier Transformation](https://aqis-conf.org/archives/eqis03/program/posters/P612-Tsurukame.pdf).

- M. Um et al., [Realization of Near-Deterministic Arithmetic Operations and Quantum State Engineering](https://arxiv.org/abs/1506.07268).

- IBM Quantum Learning, [Classical Computations on Quantum Computers](https://quantum.cloud.ibm.com/learning/en/courses/fundamentals-of-quantum-algorithms/quantum-algorithmic-foundations/simulating-classical-computations).