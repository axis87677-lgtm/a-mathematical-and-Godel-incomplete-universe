# P1 — The quantum computing predicate

## Mathematical operations instantiated in reality

**When a quantum computer performs an arithmetic operation, that operation already occurs in physical reality.** The evolution of the physical system does the work. A second system with the same relevant dynamics and the same physical roles for its inputs and outputs performs the same operation, even if nobody observes it.

This is the quantum-computing step of P1. It takes the Physical Configuration Predicate and the Physical Finite Predicate as given. It leaves the closed-universe claim and later premises open.

## 1. The same physical process

Keep $Q$ for a single run, as in the Turing predicate. Let $C$ denote the physical setup that can carry out such runs, and let $f$ be the mathematical operation being tested.

- $QC(C)$ means that $C$ is a physically operating quantum computer.
- $Physical(C)$ has the meaning given by the Physical Configuration Predicate.
- $Performs(C,f)$ means that the dynamics of $C$ produce the prescribed result of $f$ across its stated input domain. Section 2 gives the exact test.

Define the occurrence of an operation in reality by

$$
Occurs(f) \iff \exists C\,[Physical(C)\land Performs(C,f)].
$$

The quantum-computing claim is

$$
P1_{QC} \iff \forall f\,
\Big[(\exists C\,[QC(C)\land Performs(C,f)])\Rightarrow Occurs(f)\Big].
$$

**Proof.** Take the computer $C$ that performs $f$. By the meaning of $QC$, this very $C$ is physical. It therefore satisfies both conditions in $Occurs(f)$. The same physical process witnesses both claims. No second device or observer is required. $\square$

Identity enters here because the process called “the computation” and the process called “the physical evolution of this computer” are the same occurrence under P1's physical-role account.

## 2. What it means for the dynamics to perform an operation

Fix a nonempty input domain $X$, an output domain $Y$ and a function $f:X\to Y$. For exact arithmetic, let

- $E_C(x)$ be the physical input configuration for $x$, with work registers in a fixed starting state.
- $U_C$ be the unitary evolution up to the specified output stage.
- $D_C$ give the value reliably carried by the output register. For a state with no definite readout, set $D_C=\bot$, with $\bot\notin Y$.

The input and output conventions are fixed by the physical preparation and downstream couplings in advance. The output reader only reads the designated register. It cannot calculate the answer from the inputs.

$$
Performs(C,f)\iff
\forall x\in X,\quad D_C(U_C E_C(x))=f(x).
$$

Here $D_C$ describes what the output would yield with certainty under the fixed readout. A human need never perform that readout. A subsequent physical process could use the output directly. One run $Q$ gives one value of $f$. The same rule across the input domain identifies the operation.

## 3. The same operation in another physical system

Let $R$ be a second physical system, possibly one that occurs without engineering. Let $V$ be a fixed, reversible correspondence between the relevant physical configurations of $C$ and $R$. It must preserve how the inputs and outputs function in each system. For identical registers, $V$ can be the identity.

The precise sense of “same dynamics” needed for this argument is

$$
\begin{aligned}
Match(C,R,V)\iff{}&
 E_R=V E_C \\
 &\land U_R V=V U_C \\
 &\land D_R V=D_C .
\end{aligned}
$$

These equalities apply on the relevant inputs and states. They say that corresponding inputs evolve into corresponding outputs with the same physical meaning. The systems may differ elsewhere.

$$
Performs(C,f)\land Match(C,R,V)\Rightarrow Performs(R,f).
$$

**Proof.** For any allowed input $x$,

$$
\begin{aligned}
D_R(U_RE_R(x))
 &= D_R(U_R V E_C(x)) \\
 &= D_R(V U_C E_C(x)) \\
 &= D_C(U_C E_C(x)) \\
 &= f(x).
\end{aligned}
$$

Since the input was arbitrary, $R$ performs $f$ throughout the stated domain. $\square$

This proves the transfer rule. To establish a particular instance outside a computer, identify the physical system $R$ and show that the three equalities hold. Merely knowing that both systems evolve unitarily leaves their particular transformations unspecified.

## 4. Addition as a concrete test

For nonnegative $n$-bit inputs and an initially blank $(n+1)$-bit output register, consider the action

$$
U_{+}|a,b,0\rangle=|a,b,a+b\rangle.
$$

The extra output bit accommodates the largest sum. On all register states a reversible extension writes $(z+a+b)\bmod 2^{n+1}$ over $z$ while retaining both inputs. Subtraction recovers the initial $z$, so the map permutes the basis states and extends linearly to a unitary. For $n=2$, on input $|2,3,0\rangle$ the dynamics place $5$ in the output register. A reader can then use the $5$ without doing the addition. The same operation on a superposition of inputs follows by linearity.

$$
U_{+}\sum_{a,b}\alpha_{ab}|a,b,0\rangle
=\sum_{a,b}\alpha_{ab}|a,b,a+b\rangle.
$$

This separates two roles in the original mapping. The specific evolution implements addition. Superposition lets that evolution act coherently across the encoded inputs. The identity evolution is also unitary and would leave the blank register unchanged.

## 5. What would falsify the operation claim?

For a specified system and fixed input and readout conventions, the negation is

$$
\neg Performs(R,f)\iff
\exists x\in X,\quad D_R(U_R E_R(x))\ne f(x).
$$

One failing input defeats the claim of exact implementation by that setup. Failure of a proposed correspondence $V$ only defeats that particular transfer argument. Another physical process could still perform the same operation.

## Sources

- V. Vedral, A. Barenco and A. Ekert, [Quantum Networks for Elementary Arithmetic Operations](https://arxiv.org/pdf/quant-ph/9511018), equation (8). The three-register addition rule used above.
- T. G. Draper, [Addition on a Quantum Computer](https://arxiv.org/abs/quant-ph/0008033). A construction using the quantum Fourier transform and controlled phase rotations.
- Y. Tsurukame and M. Kitagawa, [NMR experiments on in-place addition circuits using quantum Fourier transformation](https://aqis-conf.org/archives/eqis03/program/posters/P612-Tsurukame.pdf). An experimental implementation of a related in-place adder. The exact equalities above specify the ideal operation.
