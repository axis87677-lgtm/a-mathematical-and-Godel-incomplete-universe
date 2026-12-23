# P1 — The Quantum Computing Predicate

## Mathematical Operations Instantiated in Reality

The Turing Predicate establishes, under P1, that the relevant quantum processes within a conscious agent's physically accessible reality implement Turing-computable mathematical functions.

The Quantum Computing Predicate identifies **which mathematical operations those physical processes perform through their natural dynamics.**

The mathematical operations examined here are those used in Peano arithmetic. The purpose of this predicate is to establish their physical implementation through quantum processes.

This predicate takes the following predicates as given:

- The Physical Configuration Predicate
- The Physical Finite Predicate
- The Turing Predicate

---

## 1. The Physical Identity of Mathematical Operations

When a quantum computer performs a mathematical operation, that operation already occurs in physical reality.

The physical configurations supply the inputs. The physical dynamics execute the transformation. The resulting physical configurations carry the output.

The mathematical operation is performed through the natural behaviour of the physical system.

Under the Physical Configuration Predicate, the entire computation consists of physical configurations and physical configuration-to-configuration transitions.

The physical process executing the mathematical operation and the computation itself are the same physical occurrence under their specified physical roles.

This follows from the law of identity.

$$
A=A
$$

Wherever the same physical dynamics occur with the same physical input and output roles, the same mathematical operation occurs.

The presence of a quantum computer, human observer or artificial machine does not determine the mathematical identity of the operation. Its physical transformation determines which operation it performs.

---

## 2. The Predicate

Let:

- $Q$ = an individual quantum computation or interaction.
- $C$ = a physically operating quantum computing system.
- $R$ = a physical system being evaluated.
- $f$ = the mathematical function being performed.
- $QC(C)$ = $C$ is a physically operating quantum computer.
- $Physical(C)$ = $C$ satisfies the Physical Configuration Predicate.
- $Performs(C,f)$ = the physical dynamics of $C$ implement the mathematical function $f$.
- $Occurs(f)$ = the mathematical operation $f$ physically occurs in reality.

The occurrence of a mathematical operation in physical reality is defined by

$$
Occurs(f)\iff
\exists C\,[Physical(C)\land Performs(C,f)].
$$

### The Quantum Computing Predicate

$$
P1_{QC}\iff
\forall f\,
\Big[
(\exists C\,[QC(C)\land Performs(C,f)])
\Rightarrow Occurs(f)
\Big].
$$

### Proof

Suppose a quantum computer $C$ performs a mathematical operation $f$.

By definition, the quantum computer is a physical system.

$$
QC(C)\Rightarrow Physical(C).
$$

Therefore,

$$
QC(C)\land Performs(C,f)
\Rightarrow
Physical(C)\land Performs(C,f).
$$

Consequently,

$$
\boxed{Occurs(f)}
$$

The physical process executing the computation establishes the physical occurrence of the mathematical operation.

$\square$

---

## 3. Identifying the Mathematical Function Performed

Let $X$ be the input domain, $Y$ the output domain and $f:X\to Y$ the mathematical function being examined.

Let:

- $E_C(x)$ = the physical configuration encoding input $x$.
- $U_C$ = the physical unitary evolution of the quantum system.
- $D_C$ = the physical readout of the resulting configuration.

The input and output roles are fixed by the physical configurations and their couplings.

A physical system performs the mathematical function $f$ if and only if

$$
Performs(C,f)\iff
\forall x\in X,\quad
D_C(U_CE_C(x))=f(x).
$$

The physical evolution produces the transformation identified by the mathematical function.

A human observer does not produce the arithmetic result by observing it. The result is already physically carried by the resulting configuration.

A subsequent physical interaction can use that configuration directly as its input.

Under the Turing Predicate, the relevant effective methods implement mathematical functions. The present predicate identifies those functions through the physical transformations they perform.

---

## 4. The Same Mathematical Operation Outside Quantum Computers

Quantum computers operate through the physical dynamics of quantum mechanics.

Those same quantum mechanical dynamics also occur naturally outside quantum computers.

Where the relevant physical transformations and physical roles are identical, the mathematical operation performed is identical.

Let $R$ be a physical system occurring outside a quantum computer.

Let $V$ be a reversible correspondence between the relevant physical configurations of $C$ and $R$, preserving their physical input and output roles.

### Identity of Physical Dynamics

$$
\begin{aligned}
SameDynamics(C,R,V)\iff{}&
E_R=VE_C\\
&\land U_RV=VU_C\\
&\land D_RV=D_C.
\end{aligned}
$$

Where:

- $E_R=VE_C$ establishes corresponding physical inputs.
- $U_RV=VU_C$ establishes corresponding physical transformations.
- $D_RV=D_C$ establishes corresponding physical outputs.

The resulting implication is

$$
Performs(C,f)\land SameDynamics(C,R,V)
\Rightarrow Performs(R,f).
$$

### Proof

For every permitted input $x$,

$$
\begin{aligned}
D_R(U_RE_R(x))
&=D_R(U_RVE_C(x))\\
&=D_R(VU_CE_C(x))\\
&=D_C(U_CE_C(x))\\
&=f(x).
\end{aligned}
$$

Therefore,

$$
\boxed{Performs(R,f)}
$$

Since the physical dynamics perform the same transformation across the corresponding inputs and outputs, the same mathematical operation occurs.

$\square$

### Physical Consequence

The mathematical operation retains its identity wherever its implementing physical dynamics occur under the same physical roles.

This applies independently of whether the physical process occurs inside a quantum computer, within a naturally occurring quantum system or without a conscious observer.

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

Let $N$ be the number operator.

$$
N|n\rangle=n|n\rangle.
$$

For the vacuum state,

$$
N|0\rangle=0|0\rangle.
$$

The occupation number of the vacuum therefore physically realises the numerical value zero.

$$
\boxed{Z=0}
$$

The physical configuration supplies the initial numerical value from which successive occupation numbers can be obtained.

---

## 7. Successor

The creation operator acts upon a definite bosonic occupation state according to

$$
\hat a^\dagger|n\rangle
=\sqrt{n+1}\,|n+1\rangle.
$$

Following successful creation, the resulting occupation number is

$$
n\rightarrow n+1.
$$

The corresponding mathematical function is

$$
\boxed{S(n)=n+1}
$$

The occupation number physically increases by one through the quantum process.

Repeated successful creation produces the succession

$$
0\rightarrow1\rightarrow2\rightarrow3\rightarrow\cdots
$$

Each individual occurrence implements the successor transformation of the occupation number.

---

## 8. Predecessor

The annihilation operator acts upon a positive definite occupation state according to

$$
\hat a|n\rangle
=\sqrt n\,|n-1\rangle,
\qquad n>0.
$$

Following successful annihilation, the resulting occupation number is

$$
n\rightarrow n-1.
$$

The corresponding mathematical function is

$$
\boxed{P(n)=n-1,\qquad n>0}
$$

The physical process decreases the occupation number by one.

At the vacuum state,

$$
\hat a|0\rangle=0.
$$

The creation and annihilation operations therefore supply the successor and predecessor transformations of their respective occupation numbers.

Arithmetic addition and subtraction of individual quanta of motion have also been experimentally implemented through controlled quantum interactions.

See [Um et al., Realization of Near-Deterministic Arithmetic Operations and Quantum State Engineering](https://arxiv.org/abs/1506.07268).

---

## 9. Addition

Addition occurs within quantum mechanics through the addition of state vectors, the addition of physical observables and quantum dynamics implementing arithmetic addition.

### Superposition

Quantum superposition satisfies

$$
|\psi\rangle
=\alpha|\psi_1\rangle+\beta|\psi_2\rangle.
$$

The mathematical operation of vector addition occurs within the linear structure of quantum mechanics.

### Addition of Occupation Numbers

Consider two physical modes with definite occupation numbers $a$ and $b$.

$$
|a,b\rangle=|a\rangle\otimes|b\rangle.
$$

The total number operator is

$$
N_{\mathrm{total}}
=N_A\otimes I+I\otimes N_B.
$$

Applying this operator gives

$$
\begin{aligned}
N_{\mathrm{total}}|a,b\rangle
&=(N_A\otimes I+I\otimes N_B)|a,b\rangle\\
&=(a+b)|a,b\rangle.
\end{aligned}
$$

The resulting total occupation number is

$$
\boxed{A(a,b)=a+b}
$$

For example,

$$
a=2,\qquad b=3.
$$

Therefore,

$$
N_{\mathrm{total}}|2,3\rangle
=5|2,3\rangle.
$$

The combined physical configuration possesses a total occupation number of five.

### Arithmetic Addition in Quantum Computing

A quantum addition operation physically implements

$$
U_+|a,b,0\rangle=|a,b,a+b\rangle.
$$

For example,

$$
U_+|2,3,0\rangle=|2,3,5\rangle.
$$

The physical evolution places the arithmetic result into the output register.

For nonnegative $n$-bit inputs, an $(n+1)$-bit output register accommodates the largest possible sum.

A reversible implementation is

$$
U_+|a,b,z\rangle
=
|a,b,(z+a+b)\bmod 2^{n+1}\rangle.
$$

With the output register initially set to zero,

$$
U_+|a,b,0\rangle=|a,b,a+b\rangle.
$$

### Addition Across Superposition

By linearity, the same physical addition operation acts across a superposition of inputs.

$$
U_+\sum_{a,b}\alpha_{ab}|a,b,0\rangle
=
\sum_{a,b}\alpha_{ab}|a,b,a+b\rangle.
$$

The physical dynamics implement the arithmetic operation across the corresponding components of the superposition.

Wherever these same dynamics occur with the same physical input and output roles, Section 4 establishes that the same mathematical operation occurs.

---

## 10. Multiplication

Multiplication occurs within quantum mechanics through the mathematical structure of tensor products and through quantum dynamics implementing arithmetic multiplication.

Consider two physical modes with definite occupation numbers $a$ and $b$.

$$
|a,b\rangle=|a\rangle\otimes|b\rangle.
$$

Applying the tensor product of the corresponding number operators gives

$$
\begin{aligned}
(N_A\otimes N_B)|a,b\rangle
&=(N_A|a\rangle)\otimes(N_B|b\rangle)\\
&=(a|a\rangle)\otimes(b|b\rangle)\\
&=ab|a,b\rangle.
\end{aligned}
$$

The resulting eigenvalue is

$$
\boxed{M(a,b)=ab}
$$

For example,

$$
(N_A\otimes N_B)|2,3\rangle
=6|2,3\rangle.
$$

### Arithmetic Multiplication in Quantum Computing

A quantum multiplication operation can physically implement

$$
U_\times|a,b,0\rangle
=|a,b,ab\rangle.
$$

For example,

$$
U_\times|2,3,0\rangle
=|2,3,6\rangle.
$$

For nonnegative $n$-bit inputs, a $2n$-bit output register accommodates the largest possible product.

A reversible implementation is

$$
U_\times|a,b,z\rangle
=
|a,b,(z+ab)\bmod 2^{2n}\rangle.
$$

With the output register initially set to zero,

$$
U_\times|a,b,0\rangle
=|a,b,ab\rangle.
$$

By linearity,

$$
U_\times\sum_{a,b}\alpha_{ab}|a,b,0\rangle
=
\sum_{a,b}\alpha_{ab}|a,b,ab\rangle.
$$

The physical evolution produces the multiplication result across the corresponding components of the superposition.

---

## 11. Iteration

Let $U$ be a unitary operation implementing the successor transformation over the relevant numerical range.

$$
U|n\rangle=|n+1\rangle.
$$

Repeated application gives

$$
U^2|n\rangle=|n+2\rangle.
$$

$$
U^3|n\rangle=|n+3\rangle.
$$

More generally, wherever the register accommodates the resulting value,

$$
\boxed{U^k|n\rangle=|n+k\rangle}
$$

Each application of the operation constitutes an individual physical transition under the Physical Finite Predicate.

The resulting sequence is

$$
s_0\rightarrow s_1\rightarrow s_2\rightarrow\cdots\rightarrow s_k.
$$

Each transition implements

$$
s_{i+1}=U(s_i).
$$

Consequently,

$$
s_k=U^k(s_0).
$$

The physical system therefore implements repeated application of a mathematical operation through successive physical state transitions.

---

## 12. The Arithmetic Relationships

The mathematical operations identified above possess the following relationships.

### Successor

$$
S(n)=n+1.
$$

### Predecessor

$$
P(S(n))=n.
$$

### Addition

$$
A(a,0)=a.
$$

$$
A(a,S(b))=S(A(a,b)).
$$

### Multiplication

$$
M(a,0)=0.
$$

$$
M(a,S(b))=A(M(a,b),a).
$$

### Iteration

$$
S^k(a)=a+k.
$$

Addition can therefore be implemented through repeated successor operations.

$$
A(a,b)=S^b(a).
$$

Multiplication can be implemented through repeated addition.

Let

$$
F_a(x)=x+a.
$$

Then

$$
M(a,b)=F_a^b(0).
$$

For example,

$$
3\times4=0+3+3+3+3=12.
$$

The same arithmetic result can be obtained through successive physical applications of the corresponding mathematical operation.

---

## 13. The Arithmetic Operations of Peano Arithmetic

Let

$$
\mathcal A_n=\{0,1,\ldots,2^n-1\}.
$$

Let $\mathcal O_n$ contain the arithmetic operations examined in this predicate, restricted to the corresponding permitted inputs and supplied with sufficient output capacity.

| Arithmetic operation | Mathematical function | Output capacity |
|---|---|---|
| Zero | $Z(a)=0$ | $1$ bit |
| Successor | $S(a)=a+1$ | $n+1$ bits |
| Predecessor | $P(a)=a-1,\quad a>0$ | $n$ bits |
| Addition | $A(a,b)=a+b$ | $n+1$ bits |
| Multiplication | $M(a,b)=ab$ | $2n$ bits |
| Iteration of successor | $S^k(a)=a+k$ | $n+1$ bits |

Let $C\preceq R$ mean that $C$ is a physical system contained within $R$.

The arithmetic-operation condition of the Quantum Computing Predicate is

$$
ArithmeticOps(R,n)\iff
\forall f\in\mathcal O_n\;
\exists C\preceq R,\quad Performs(C,f).
$$

The corresponding condition across every finite input width is

$$
ArithmeticOps(R)\iff
\forall n\geq1,\quad ArithmeticOps(R,n).
$$

This expresses the physical availability of the mathematical operations of zero, successor, addition and multiplication, together with predecessor and iteration, across the specified numerical domains.

Each individual implementation operates through physical configurations and physical state transitions.

The focus of this predicate is the arithmetic operations themselves and their physical realisation.

---

## 14. Negation Through De Morgan's Laws

### Negation of Physical Occurrence

$$
\neg Occurs(f)
\iff
\forall C\,
[\neg Physical(C)\lor\neg Performs(C,f)].
$$

### Negation of the Quantum Computing Predicate

$$
\begin{aligned}
\neg P1_{QC}\iff
\exists f\;\Big[
&(\exists C\,[QC(C)\land Performs(C,f)])\\
&\land\neg Occurs(f)
\Big].
\end{aligned}
$$

For the Quantum Computing Predicate to be false, there must exist a mathematical operation performed by a physically operating quantum computer that does not physically occur in reality.

### Negation of Physical Implementation

$$
\neg Performs(C,f)
\iff
\exists x\in X,\quad
D_C(U_CE_C(x))\ne f(x).
$$

### Negation of the Identity of Physical Dynamics

$$
\begin{aligned}
\neg SameDynamics(C,R,V)\iff{}&
E_R\ne VE_C\\
&\lor U_RV\ne VU_C\\
&\lor D_RV\ne D_C.
\end{aligned}
$$

### Negation of the Arithmetic Operations Condition

$$
\neg ArithmeticOps(R,n)\iff
\exists f\in\mathcal O_n\;
\forall C\preceq R,\quad
\neg Performs(C,f).
$$

Across every finite input width,

$$
\neg ArithmeticOps(R)\iff
\exists n\geq1,\quad
\neg ArithmeticOps(R,n).
$$

---

## 15. Connection to the Turing Predicate

The Turing Predicate establishes, under P1's premises, that the relevant quantum processes implement Turing-computable mathematical functions.

The Quantum Computing Predicate identifies the particular mathematical functions those physical dynamics perform.

The relationship between the two predicates is as follows.

1. The Turing Predicate establishes the mathematical character of the relevant effective physical processes.
2. The Quantum Computing Predicate identifies the arithmetic transformations performed by those processes.
3. The Physical Configuration Predicate identifies their implementation as physical configurations and transitions.
4. The Physical Finite Predicate establishes the conditions under which each individual operation is physically completed through finite means.
5. The identity of physical dynamics establishes that the same mathematical operation occurs wherever the corresponding physical transformation and physical roles are realised.

---

## Conclusion

The mathematical operations used in quantum computing are physically performed through quantum mechanical dynamics.

The operations of zero, successor, predecessor, addition, multiplication and iteration are physically realisable through the corresponding quantum configurations and transformations described above.

These include the fundamental arithmetic operations used in Peano arithmetic.

Under the Physical Configuration Predicate, the physical evolution performing a mathematical operation and the execution of that operation are the same physical occurrence.

Wherever those same physical dynamics occur with the same physical input and output roles, they perform the same mathematical operation, independently of whether they occur inside a quantum computer or outside one.

**The Turing Predicate establishes the mathematical character of the relevant physical processes. The Quantum Computing Predicate establishes which mathematical operations those processes perform.**

**Reality possesses the same mathematical strength as Peano arithmetic in terms of the arithmetic operations it physically instantiates.**

Here, mathematical strength refers specifically to the operational capability of physically performing the arithmetic transformations identified throughout this predicate.

---

## Sources

- V. Vedral, A. Barenco and A. Ekert, [Quantum Networks for Elementary Arithmetic Operations](https://arxiv.org/abs/quant-ph/9511018).

- T. G. Draper, [Addition on a Quantum Computer](https://arxiv.org/abs/quant-ph/0008033).

- Y. Tsurukame and M. Kitagawa, [NMR Experiments on In-Place Addition Circuits Using Quantum Fourier Transformation](https://aqis-conf.org/archives/eqis03/program/posters/P612-Tsurukame.pdf).

- M. Um et al., [Realization of Near-Deterministic Arithmetic Operations and Quantum State Engineering](https://arxiv.org/abs/1506.07268).

- IBM Quantum Learning, [Classical Computations on Quantum Computers](https://quantum.cloud.ibm.com/learning/en/courses/fundamentals-of-quantum-algorithms/quantum-algorithmic-foundations/simulating-classical-computations).
