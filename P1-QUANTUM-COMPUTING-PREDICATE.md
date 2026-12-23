# P1 — The Quantum Computing Predicate

## Mathematical Operations Instantiated in Reality

**When a quantum computer performs an arithmetic operation, that operation already occurs in physical reality.** The evolution of the physical system does the work. A second system with the same relevant dynamics and the same physical roles for its inputs and outputs performs the same operation, even if nobody observes it.

This step of P1 uses the Physical Configuration Predicate and the Physical Finite Predicate.

---

## 1. The Same Physical Process

Keep $Q$ for a single run, as in the Turing predicate. Let $C$ denote the physical setup that can carry out such runs, and let $f$ be the mathematical operation being tested.

- $QC(C)$ means that $C$ is a physically operating quantum computer.
- $Physical(C)$ has the meaning given by the Physical Configuration Predicate.
- $Performs(C,f)$ means that the dynamics of $C$ produce the prescribed result of $f$ across its stated input domain. Section 2 gives the exact test.

Define the occurrence of an operation in reality by

$$
Occurs(f) \iff \exists C\,[Physical(C)\land Performs(C,f)].
$$

**The quantum-computing claim is**

$$
P1_{QC} \iff \forall f\,
\Big[(\exists C\,[QC(C)\land Performs(C,f)])\Rightarrow Occurs(f)\Big].
$$

### Proof

Take the computer $C$ that performs $f$. By the meaning of $QC$, this very $C$ is physical. It therefore satisfies both conditions in $Occurs(f)$. The same physical process witnesses both claims. No second device or observer is required. $\square$

Identity enters here because the process called “the computation” and the process called “the physical evolution of this computer” are the same occurrence under P1's physical-role account.

---

## 2. What It Means for the Dynamics to Perform an Operation

Fix a nonempty input domain $X$, an output domain $Y$ and a function $f:X\to Y$. For exact arithmetic, let

- $E_C(x)$ be the physical input configuration for $x$, with work registers in a fixed starting state.
- $U_C$ be the unitary evolution up to the specified output stage.
- $D_C$ give the value reliably carried by the output register. For a state with no definite readout, set $D_C=\bot$, with $\bot\notin Y$.

Physical preparation and downstream couplings fix the input and output conventions in advance. The readout reports the value already present in the designated output register.

$$
Performs(C,f)\iff
\forall x\in X,\quad D_C(U_C E_C(x))=f(x).
$$

Here $D_C$ describes what the output would yield with certainty under the fixed readout.

A human need never perform that readout. A subsequent physical process could use the output directly. One run $Q$ gives one value of $f$. The same rule across the input domain identifies the operation.

---

## 3. The Same Operation in Another Physical System

Let $R$ be a second physical system, possibly one that occurs without engineering. Let $V$ be a fixed, reversible correspondence between the relevant physical configurations of $C$ and $R$. It must preserve how the inputs and outputs function in each system. For identical registers, $V$ can be the identity.

The precise sense of “same dynamics” needed for this argument is

$$
\begin{aligned}
Match(C,R,V)\iff{}&
E_R=V E_C \\
&\land U_R V=V U_C \\
&\land D_R V=D_C.
\end{aligned}
$$

These equalities apply on the relevant inputs and states. They say that corresponding inputs evolve into corresponding outputs with the same physical meaning. The systems may differ elsewhere.

$$
Performs(C,f)\land Match(C,R,V)\Rightarrow Performs(R,f).
$$

### Proof

For any allowed input $x$,

$$
\begin{aligned}
D_R(U_RE_R(x))
&=D_R(U_R V E_C(x)) \\
&=D_R(V U_C E_C(x)) \\
&=D_C(U_C E_C(x)) \\
&=f(x).
\end{aligned}
$$

Since the input was arbitrary, $R$ performs $f$ throughout the stated domain. $\square$

### Transfer to Nature

Whenever a naturally occurring system $R$ satisfies $Match(C,R,V)$, its own dynamics perform the same operation $f$ outside the quantum computer.

---

## 4. Addition as a Concrete Test

For nonnegative $n$-bit inputs and an initially blank $(n+1)$-bit output register, consider the action

$$
U_{+}|a,b,0\rangle=|a,b,a+b\rangle.
$$

The extra output bit accommodates the largest sum. On all register states a reversible extension writes $(z+a+b)\bmod 2^{n+1}$ over $z$ while retaining both inputs. Subtraction recovers the initial $z$, so the map permutes the basis states and extends linearly to a unitary.

For $n=2$, on input $|2,3,0\rangle$ the dynamics place $5$ in the output register. A reader can then use the $5$ without doing the addition.

### How the Gates Produce the Sum

Take one-bit inputs $a,b$ and two blank output bits. Two controlled flips, one controlled by $a$ and one by $b$, write $a\oplus b$ into the low bit. A flip controlled jointly by $a$ and $b$ writes $ab$ into the high bit. Together the two bits carry

$$
2ab+(a\oplus b)=a+b.
$$

For $a=b=1$, the low bit flips twice and the high bit flips once. The output is binary $10$, which is $2$. The physical transitions have already produced the sum before anyone reads it.

For the general adder, the action on a superposition of inputs follows by linearity.

$$
U_{+}\sum_{a,b}\alpha_{ab}|a,b,0\rangle
=\sum_{a,b}\alpha_{ab}|a,b,a+b\rangle.
$$

The adder writes the sum for each input pair while preserving the amplitudes of the superposition.

---

## 5. What Would Falsify the Operation Claim?

For a specified system and fixed input and readout conventions, the negation is

$$
\neg Performs(R,f)\iff
\exists x\in X,\quad D_R(U_R E_R(x))\ne f(x).
$$

The negation holds exactly when at least one allowed input produces a readout different from $f(x)$, including an undefined readout $D_R=\bot$.

---

## 6. The Arithmetic Operations in P1

P1 asks which arithmetic operations the physical dynamics perform. An operation is identified by what it does across its allowed inputs. For example, a system performs successor if a physical input carrying $a$ leads to an output carrying $a+1$ for every allowed $a$.

Let $A_n=\{0,\ldots,2^n-1\}$ for $n\ge 1$. Let $\mathcal O_n$ be the set of the following functions on inputs from $A_n$, with the stated restrictions. The last column gives sufficient space for an exact result in a blank binary register.

| Operation | Output | Output bits |
|:---|:---:|:---:|
| Zero | $Z(a)=0$ | $1$ |
| Successor | $S(a)=a+1$ | $n+1$ |
| Predecessor on positive inputs | $P(a)=a-1$ for $a>0$ | $n$ |
| Addition | $A(a,b)=a+b$ | $n+1$ |
| Multiplication | $M(a,b)=ab$ | $2n$ |
| Iteration of successor | $S^k(a)=a+k$ for $k\in A_n$ | $n+1$ |

Write $C\preceq R$ when $C$ is a physical setup within $R$, possibly $R$ itself. The predicate for the presence of these operations in $R$ is

$$
ArithmeticOps(R,n)\iff
\forall f\in\mathcal O_n\ \exists C\preceq R,\quad Performs(C,f).
$$

Different physical setups can perform different operations. Since $S^k(a)=a+k$, the addition and iteration rows agree as functions of their two inputs. The predicate tests the output. Section 7 describes the extra condition for repeated physical steps.

**The negation of the predicate is**

$$
\neg ArithmeticOps(R,n)\iff
\exists f\in\mathcal O_n\ \forall C\preceq R,\quad \neg Performs(C,f).
$$

For a proposed width $n$, one missing operation defeats the collection claim. A claim covering every finite input width requires $\forall n\ge 1,\ ArithmeticOps(R,n)$.

### How the Dynamics Can Produce Those Values

For each function in the table, let $x$ collect its inputs and let $w$ be the specified output width. A reversible implementation can act as follows.

$$
U_f|x,z\rangle=|x,(z+f(x))\bmod 2^w\rangle.
$$

For each fixed $x$, subtraction of $f(x)$ modulo $2^w$ recovers $z$. The map therefore permutes the basis states and extends to a unitary. With $z=0$, the output is exactly $f(x)$ because the chosen width holds the result. For predecessor the map can leave the register unchanged on the unused input $a=0$.

This construction specifies a unitary for each operation. To verify a physical implementation, check that its evolution has this action on the specified inputs. Section 3 then transfers the operation to any matching system, including a naturally occurring one.

The operations fit together in the usual way wherever the registers accommodate the intermediate values.

$$
\begin{aligned}
A(a,0)&=a, & A(a,S(b))&=S(A(a,b)),\\
M(a,0)&=0, & M(a,S(b))&=A(M(a,b),a).
\end{aligned}
$$

For example, $M(3,S(2))=M(3,3)=9$ and $A(M(3,2),3)=A(6,3)=9$. A multiplier and repeated addition can produce the same number through different physical transitions. To establish actual iteration, identify the repeated transitions as well as the final value.

---

## 7. Where the Arithmetic Appears in Quantum Dynamics

### Zero, Successor and Predecessor

For a bosonic mode, the number operator $N$ gives $N|a\rangle=a|a\rangle$. The vacuum $|0\rangle$ has occupation number zero. The creation and annihilation operators act by

$$
\begin{aligned}
\hat a^\dagger|a\rangle
&=\sqrt{a+1}\,|a+1\rangle,\\
\hat a|a\rangle
&=\sqrt a\,|a-1\rangle \quad (a>0).
\end{aligned}
$$

On a definite occupation state, a successful creation or removal changes the occupation number by successor or predecessor. At zero, $\hat a|0\rangle$ is the zero vector. The factors in these equations matter for superpositions because they change relative amplitudes. A deterministic shift of an encoded register requires a physical implementation satisfying Section 2.

In a trapped-ion experiment, [Um and colleagues](https://arxiv.org/abs/1506.07268) used a controlled interaction to add or remove a single quantum of motion. Their experiment illustrates how the dynamics can implement an arithmetic shift and why the distinction from the bare ladder operators matters.

### Addition and Multiplication

Let $|a,b\rangle=|a\rangle\otimes|b\rangle$ describe two modes with definite occupations. Let $I$ denote the identity on the relevant mode. Then

$$
\begin{aligned}
(N_A\otimes I+I\otimes N_B)|a,b\rangle
&=(a+b)|a,b\rangle,\\
(N_A\otimes N_B)|a,b\rangle
&=ab|a,b\rangle.
\end{aligned}
$$

For occupations $2$ and $3$, the total number is $5$ and the product observable has value $6$. The tensor product of the two states carries the pair $(2,3)$. The product of the number observables gives the factor $2\cdot 3$. To claim that a device writes $6$ into an output register, identify the coupling that produces that output.

Superposition adds **state vectors**. The adder in Section 4 adds **integers stored in two registers**. The distinction is visible on the same example. A superposition of $|2\rangle$ and $|3\rangle$ has no definite occupation of $5$. The adder takes $|2,3,0\rangle$ to $|2,3,5\rangle$.

### Iteration

If $U$ increments a register by one modulo its capacity, then $U^k|a\rangle=|a+k\rangle$ whenever the register can hold the result without overflow.

Each application performs one successor operation. The completed sequence performs $k$ iterations. Mathematical induction is a rule for proving statements about every $k$.

---

## 8. Classical Truth Operations from Arithmetic

For $p,q\in\{0,1\}$, use $0$ for false and $1$ for true. Suppose the physical outputs can feed the next operation and the lowest bit of the successor register is accessible. Define

$$
B(p)=S(p)\bmod 2,\qquad M(p,q)=pq.
$$

The successor of $0$ is binary $01$ and the successor of $1$ is binary $10$. Reading the lowest bit therefore gives negation. Multiplication gives conjunction.

| $p$ | $q$ | $B(p)$ | $M(p,q)$ | $B(M(B(p),B(q)))$ | $B(M(p,B(q)))$ |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 0 | 0 | 1 | 0 | 0 | 1 |
| 0 | 1 | 1 | 0 | 1 | 1 |
| 1 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 | 1 | 1 |

The last two columns give disjunction and material implication. Thus

$$
\begin{aligned}
\neg p &= B(p), & p\land q &= M(p,q),\\
p\lor q &= B(M(B(p),B(q))), & p\to q &= B(M(p,B(q))).
\end{aligned}
$$

Each operation returns a bit. Feeding those bits into successive operations evaluates any finite formula built from these connectives, given enough physical resources.

In particular, $p\lor\neg p$ always evaluates to $1$. Since $p\land\neg p$ always evaluates to $0$, the formula $(p\land\neg p)\to q$ evaluates to $1$ for either value of $q$.

### Conclusion for P1

The same physical arithmetic that performs successor and multiplication can implement classical propositional truth tables on encoded bits. Whenever the input roles, evolution and output roles match, the same conclusion holds outside a quantum computer.

### Connection to P2 and P3

P2 identifies the physical transitions that count as derivations. P3 uses classical logic for the resulting system as a whole and applies the principle of explosion in its consistency argument.

---

## Sources

- V. Vedral, A. Barenco and A. Ekert, [Quantum Networks for Elementary Arithmetic Operations](https://arxiv.org/pdf/quant-ph/9511018), equation (8). The three-register addition rule used above.

- T. G. Draper, [Addition on a Quantum Computer](https://arxiv.org/abs/quant-ph/0008033). A construction using the quantum Fourier transform and controlled phase rotations.

- Y. Tsurukame and M. Kitagawa, [NMR experiments on in-place addition circuits using quantum Fourier transformation](https://aqis-conf.org/archives/eqis03/program/posters/P612-Tsurukame.pdf). An experimental implementation of an in-place adder.

- M. Um et al., [Realization of near-deterministic arithmetic operations and quantum state engineering](https://arxiv.org/abs/1506.07268). Single-phonon addition and subtraction in a trapped ion.

- IBM Quantum Learning, [Classical computations on quantum computers](https://quantum.cloud.ibm.com/learning/en/courses/fundamentals-of-quantum-algorithms/quantum-algorithmic-foundations/simulating-classical-computations). Reversible implementations of Boolean functions.
