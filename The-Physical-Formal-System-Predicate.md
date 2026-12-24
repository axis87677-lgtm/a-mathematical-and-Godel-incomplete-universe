# P2 — The Physical Formal System Predicate

## The physical realisation of a Post formal system

P1 establishes the mathematical structure of physical processes under the Physical Configuration Predicate, the Physical Finite Predicate, the Turing Predicate and the Mathematical Totality and Consistency Predicate.

P2 identifies the formal structure physically instantiated by those processes.

Under the physical ontology established in P1, symbols, configurations, instructions, production rules and derivations are physical configurations and physical transitions under their respective functional descriptions.

The same physical structure established in P1 supplies the primitives of a Post formal system.

---

## 1. The primitives of a formal system

Let a Post-style formal system be represented by the triple

$$
\mathcal F=(A,I,R)
$$

where:

- $A$ is a finite, nonempty alphabet.
- $I$ is a finite, nonempty collection of initial strings.
- $R$ is a finite collection of production rules.
- $A^*$ is the collection of all finite strings over $A$, including the empty string.
- $A^+$ is the collection of all nonempty finite strings over $A$.

Each production rule specifies an allowed transformation of one string into another.

A production scheme may contain variables representing arbitrary finite strings. One finite production scheme can therefore govern indefinitely many applications.

Write

$$
u\Rightarrow_R v
$$

when one application of a production rule transforms $u$ into $v$.

Write

$$
u\Rightarrow_R^*v
$$

when a finite sequence of zero or more permitted production steps transforms $u$ into $v$.

A string is derivable when it is reachable from an initial string through the production rules.

$$
\operatorname{Derivable}_{\mathcal F}(w)
\iff
\exists i\in I,\quad i\Rightarrow_R^*w.
$$

---

## 2. The physical realisation of the primitives

Let $X$ denote a physical system.

Define:

- $\mathcal C(X)$ as the collection of physical configurations of $X$ at the specified physical scale.
- $\mathcal C_0(X)$ as the collection of permitted starting configurations.
- $c\to_X d$ as an elementary physical transition from configuration $c$ to configuration $d$.
- $E$ as the correspondence assigning each relevant physical configuration its finite symbolic description.

Under the physical-role account established in P1, the correspondence identifies the physical roles occupied by the configurations.

| Formal primitive | Physical realisation |
|---|---|
| Alphabet $A$ | Physical symbol configurations |
| String | A physical arrangement of symbol configurations |
| Initial strings $I$ | Permitted initial physical configurations |
| Production rules $R$ | The physical dynamical rules governing transitions |
| Production step | A physical configuration-to-configuration transition |
| Derivation | A finite sequence of permitted physical transitions |
| Derivable string | A physically reachable encoded configuration |

The physical configuration functioning as a symbol is itself the symbol under its physical description.

The physical process implementing a production rule is itself the application of that rule.

No additional nonphysical symbol, instruction or derivation layer is required.

---

## 3. The physical formal system predicate

Let

$$
E:\mathcal C(X)\to A^+
$$

be a faithful encoding of the physical configurations.

Faithfulness requires that distinct physical configurations within the stated domain remain distinguishable under the encoding.

$$
\operatorname{Faithful}(E)
\iff
\forall c,d\in\mathcal C(X),
\quad
E(c)=E(d)\Rightarrow c=d.
$$

The initial strings must correspond exactly to the permitted starting configurations.

$$
I=E[\mathcal C_0(X)].
$$

The production rules must correspond exactly to the permitted physical transitions.

$$
\begin{aligned}
\operatorname{ProductionMatch}(X,E,R)
\iff {}&
\forall c\in\mathcal C(X)\;\forall w\in A^+,
\\
&\Big[
E(c)\Rightarrow_R w
\\
&\iff
\exists d\in\mathcal C(X)
\big(c\to_X d\land w=E(d)\big)
\Big].
\end{aligned}
$$

This establishes both directions of the correspondence.

1. Every permitted physical transition supplies a permitted production step.
2. Every permitted production step from an encoded configuration corresponds to a permitted physical transition.

The complete predicate is therefore

$$
\boxed{
\begin{aligned}
P2(X)\iff
\exists A,I,R,E\;\big[
&\operatorname{PostSystem}(A,I,R)
\\
&\land\operatorname{Faithful}(E)
\\
&\land I=E[\mathcal C_0(X)]
\\
&\land\operatorname{ProductionMatch}(X,E,R)
\big].
\end{aligned}
}
$$

Where $\operatorname{PostSystem}(A,I,R)$ means that the alphabet, initial strings and production rules satisfy the conditions specified in Section 1.

---

## 4. Physical reachability and formal derivability

Define physical reachability by

$$
\operatorname{Reachable}_X(c)
\iff
\exists c_0\in\mathcal C_0(X),
\quad c_0\to_X^*c.
$$

Here $\to_X^*$ denotes a finite sequence of zero or more permitted physical transitions.

The Physical Formal System Predicate establishes the following equivalence.

$$
\boxed{
\operatorname{Reachable}_X(c)
\iff
\operatorname{Derivable}_{\mathcal F}(E(c)).
}
$$

### Proof

Suppose a physical configuration $c$ is reachable.

There exists a finite sequence

$$
c_0\to_X c_1\to_X\cdots\to_X c_n=c.
$$

By the correspondence between the initial physical configurations and initial strings,

$$
E(c_0)\in I.
$$

By the production correspondence, every physical transition supplies a production step.

$$
E(c_0)\Rightarrow_R E(c_1)
\Rightarrow_R\cdots
\Rightarrow_R E(c_n).
$$

Therefore,

$$
\operatorname{Derivable}_{\mathcal F}(E(c)).
$$

Conversely, suppose $E(c)$ is derivable.

There exists a sequence

$$
w_0\Rightarrow_R w_1
\Rightarrow_R\cdots
\Rightarrow_R w_n=E(c)
$$

with $w_0\in I$.

The initial-string condition supplies an initial physical configuration $c_0$ satisfying

$$
w_0=E(c_0).
$$

The production correspondence supplies a permitted physical transition for each subsequent production step.

By induction on the length of the derivation,

$$
c_0\to_X c_1\to_X\cdots\to_X c_n.
$$

Since

$$
E(c_n)=E(c),
$$

faithfulness gives

$$
c_n=c.
$$

Therefore,

$$
\operatorname{Reachable}_X(c).
$$

Hence,

$$
\boxed{
\operatorname{Reachable}_X(c)
\iff
\operatorname{Derivable}_{\mathcal F}(E(c)).
}
\qquad\square
$$

**Physical reachability and formal derivability describe the same transition structure under the established correspondence.**

---

## 5. Quantum dynamics as physical production

Under P1, the mathematical structure of the closed quantum system is governed globally by unitary evolution.

For a time-independent Hamiltonian,

$$
U(t)=e^{-iHt/\hbar}.
$$

The evolution of a physical quantum configuration is given by

$$
|\Psi(t)\rangle=U(t)|\Psi(0)\rangle.
$$

For a specified elementary interval $\Delta t$,

$$
|\Psi_{n+1}\rangle
=
U(\Delta t)|\Psi_n\rangle.
$$

The physical Hamiltonian determines the evolution, and the resulting unitary transformation determines the next quantum configuration.

Under the production correspondence,

$$
|\Psi_n\rangle\to_X|\Psi_{n+1}\rangle
$$

corresponds to

$$
E(|\Psi_n\rangle)
\Rightarrow_R
E(|\Psi_{n+1}\rangle).
$$

Repeated applications produce

$$
|\Psi_0\rangle
\to_X|\Psi_1\rangle
\to_X|\Psi_2\rangle
\to_X\cdots
$$

and therefore

$$
E(|\Psi_0\rangle)
\Rightarrow_R E(|\Psi_1\rangle)
\Rightarrow_R E(|\Psi_2\rangle)
\Rightarrow_R\cdots.
$$

Each individual transition is a distinct physical occurrence, as established by the Physical Finite Predicate.

The surrounding sequence may continue indefinitely while each completed finite sequence constitutes a finite derivation.

---

## 6. Uniform physical production rules

A finite collection of production rules can govern an indefinitely continuing collection of physical transitions.

Let $L$ and $W$ represent arbitrary finite surrounding strings.

Let $u$ represent a physical configuration participating in a local interaction, and let $v$ represent the resulting configuration.

A production rule may take the form

$$
LuW\Rightarrow_R LvW.
$$

The surrounding configurations remain unchanged during that specified elementary operation.

Suppose the following conditions hold.

1. The physical configurations are faithfully represented by finite strings over a common finite alphabet.
2. The permitted initial configurations have a finite initial presentation.
3. Every elementary transition is determined by one of finitely many local configuration patterns and replacement rules.
4. Each pattern includes the physical conditions required for its application.
5. The permitted replacements correspond exactly to the permitted physical transitions.

If the relevant input and replacement patterns have a common finite length bound $k$, then

$$
\bigcup_{j=0}^{k}A^j
$$

is finite because $A$ and $k$ are finite.

Consequently, the collection of possible pattern pairs drawn from this domain is finite.

A finite production system can therefore specify those permitted transformations.

Define

$$
\begin{aligned}
\operatorname{UniformProduction}(X)\iff{}&
\operatorname{FiniteAlphabet}(X)
\\
&\land\operatorname{FaithfulEncoding}(X)
\\
&\land\operatorname{FiniteInitialPresentation}(X)
\\
&\land\operatorname{FiniteProductionSchemes}(X)
\\
&\land\operatorname{ExactTransitionMatch}(X).
\end{aligned}
$$

All five conditions refer to the same physical presentation of $X$.

Therefore,

$$
\boxed{
\operatorname{UniformProduction}(X)
\Rightarrow P2(X).
}
$$

The number of applications of a production rule is independent of the number of rules required to specify it.

One rule can be applied repeatedly throughout an indefinitely continuing physical history.

---

## 7. A concrete quantum mechanical realisation

Consider a quantum system with two control bits $p,q$ and one target bit $t$.

Let

$$
p,q,t\in\{0,1\}.
$$

The physical process consists of three successive quantum operations.

1. A Hadamard gate $H$ acting on the target.
2. A controlled-controlled-Z gate $K$ acting on the three registers.
3. A second Hadamard gate $H$ acting on the target.

Define

$$
|s_t\rangle
=
\frac{|0\rangle+(-1)^t|1\rangle}{\sqrt2}.
$$

Thus,

$$
|s_0\rangle=|+\rangle,
\qquad
|s_1\rangle=|-\rangle.
$$

The first Hadamard operation gives

$$
H|t\rangle=|s_t\rangle.
$$

The controlled-controlled-Z operation gives

$$
K|p,q,s_t\rangle
=
|p,q,s_{t\oplus pq}\rangle.
$$

The final Hadamard operation gives

$$
H|s_{t\oplus pq}\rangle
=
|t\oplus pq\rangle.
$$

The complete physical transformation is therefore

$$
\boxed{
|p,q,t\rangle
\longmapsto
|p,q,t\oplus pq\rangle.
}
$$

### The physical alphabet

Let

$$
A=\{0,1,+,-,H,K\}.
$$

The symbols identify the physical register configurations and the remaining physical control operations.

### The initial strings

$$
I=\{pqtHKH\mid p,q,t\in\{0,1\}\}.
$$

There are eight permitted initial strings.

### The production rules

Let $W$ denote the remaining sequence of control operations.

For each $p,q,t\in\{0,1\}$, define

$$
pqtHW\Rightarrow_R pqs_tW,
$$

$$
pqs_tKW\Rightarrow_R pqs_{t\oplus pq}W,
$$

$$
pqs_tHW\Rightarrow_R pqtW.
$$

Here $s_0$ denotes the symbol $+$ and $s_1$ denotes the symbol $-$.

These three production schemes yield twenty-four concrete rules when the binary parameters are expanded.

### Example derivation

Take the initial configuration

$$
110HKH.
$$

The first physical operation produces

$$
110HKH\Rightarrow_R11{+}KH.
$$

The second physical operation produces

$$
11{+}KH\Rightarrow_R11{-}H.
$$

The third physical operation produces

$$
11{-}H\Rightarrow_R111.
$$

The complete derivation is

$$
\boxed{
110HKH
\Rightarrow_R11{+}KH
\Rightarrow_R11{-}H
\Rightarrow_R111.
}
$$

The corresponding quantum evolution is

$$
|110\rangle
\to|11+\rangle
\to|11-\rangle
\to|111\rangle.
$$

The physical evolution implements the production steps directly.

The target register initially contains $0$ and finally contains

$$
0\oplus(1\cdot1)=1.
$$

For an initially blank target register, the system performs conjunction.

$$
t=0\Rightarrow t'=pq.
$$

For a target register initially containing $1$, it performs NAND.

$$
t=1\Rightarrow t'=1-pq.
$$

Setting $q=t=1$ produces negation.

$$
t'=1-p.
$$

The same physical dynamics therefore instantiate both the production structure of P2 and the mathematical operations identified in P1.

No intermediate measurement or conscious intervention is required.

---

## 8. The same formal structure in naturally occurring systems

The transfer principle established in the Quantum Computing Predicate applies equally to physical production rules.

Let $X$ be a physical system satisfying $P2(X)$.

Let $Y$ be another physical system with a reversible correspondence

$$
V:\mathcal C(X)\to\mathcal C(Y).
$$

Suppose the correspondence preserves the initial configurations and physical transitions.

$$
V[\mathcal C_0(X)]=\mathcal C_0(Y).
$$

$$
\forall c,d\in\mathcal C(X),
\quad
c\to_X d
\iff
V(c)\to_Y V(d).
$$

Define

$$
E_Y=E_X\circ V^{-1}.
$$

Then

$$
E_Y(V(c))=E_X(c).
$$

Consequently, the same production rules apply to the corresponding physical configurations of $Y$.

$$
\boxed{
P2(X)\land\operatorname{Match}(X,Y,V)
\Rightarrow P2(Y).
}
$$

### Proof

The reversible correspondence preserves the initial configurations, the distinction between configurations and every permitted physical transition.

The encoding $E_Y$ therefore satisfies the same alphabet, initial-string and production requirements as $E_X$.

Hence,

$$
P2(Y).
\qquad\square
$$

Whenever the same relevant physical structure occurs naturally, the same formal structure is physically instantiated.

The presence of a human engineer or observer does not determine whether the production rules operate.

---

## 9. Application to reality in its totality

Let $\Omega_h$ denote the total physical reality established by the Mathematical Totality and Consistency Predicate.

Under P1, all physical systems and their interactions belong to the same closed mathematical structure.

The physical configurations supply the symbol arrangements.

The permitted starting configurations supply the initial strings.

The physical dynamics, including the Hamiltonian and resulting unitary evolution, supply the transformations represented by the production rules.

The uniform production condition requires one common finite presentation governing the relevant configurations and transitions throughout the totality, including interactions between its constituent systems.

The resulting inference is

$$
\boxed{
\begin{gathered}
\operatorname{ClosedMath}_h(\Omega_h,\sigma)
\\
\land
\\
\operatorname{UniformProduction}(\Omega_h)
\\
\Downarrow
\\
P2(\Omega_h).
\end{gathered}
}
$$

The totality may contain indefinitely many physical interactions and indefinitely long sequences of physical transitions.

Each finite sequence of permitted transitions constitutes a finite derivation under the established correspondence.

The existence of an indefinitely continuing physical history does not require a final production step.

---

## 10. What would falsify the predicate?

By De Morgan's laws, the negation of the Physical Formal System Predicate is

$$
\boxed{
\begin{aligned}
\neg P2(X)\iff
\forall A,I,R,E\;\big[
&\neg\operatorname{PostSystem}(A,I,R)
\\
&\lor\neg\operatorname{Faithful}(E)
\\
&\lor I\ne E[\mathcal C_0(X)]
\\
&\lor\neg\operatorname{ProductionMatch}(X,E,R)
\big].
\end{aligned}
}
$$

For the predicate to be false, every proposed presentation must fail at least one of the following conditions.

1. The alphabet, initial strings and production rules satisfy the formal requirements.
2. The physical configurations possess a faithful encoding.
3. The initial strings correspond to the permitted starting configurations.
4. The production rules correspond exactly to the permitted physical transitions.

The production correspondence itself fails precisely when at least one of the following occurs.

### A physical transition has no corresponding production step

$$
\exists c,d\in\mathcal C(X),
\quad
c\to_X d
\land
\neg(E(c)\Rightarrow_R E(d)).
$$

### A production step has no corresponding physical transition

$$
\begin{aligned}
\exists c\in\mathcal C(X)\;\exists w\in A^+,
\quad
&E(c)\Rightarrow_R w
\\
&\land
\neg\exists d\in\mathcal C(X)
\\
&\big[c\to_X d\land E(d)=w\big].
\end{aligned}
$$

Together, these exhaust the ways in which the exact production correspondence can fail.

---

## Conclusion

P1 establishes the mathematical character of the relevant physical processes.

P2 identifies the formal structure of those processes through the physical realisation of an alphabet, initial strings and production rules.

Under the Physical Configuration Predicate, each symbol is a physical configuration, each application of a production rule is a physical transition, and each finite derivation is a finite sequence of those transitions.

The resulting equivalence is

$$
\boxed{
\operatorname{Reachable}_X(c)
\iff
\operatorname{Derivable}_{\mathcal F}(E(c)).
}
$$

**Under P1 and the uniform production conditions established in P2, reality physically instantiates a Post-style formal system whose derivations correspond exactly to its permitted finite configuration-to-configuration transitions.**

---

## Sources

- [Emil L. Post — Formal Reductions of the General Combinatorial Decision Problem (1943)](https://www.jstor.org/stable/2371809).

- [IBM Quantum — Hadamard Gate](https://quantum.cloud.ibm.com/docs/en/api/qiskit/qiskit.circuit.library.HGate).

- [IBM Quantum — Controlled-Controlled-Z Gate](https://quantum.cloud.ibm.com/docs/en/api/qiskit/qiskit.circuit.library.CCZGate).