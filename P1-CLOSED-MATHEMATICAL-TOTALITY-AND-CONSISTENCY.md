# P1 — Reality as one closed mathematical system

**Claim.** If independently specified mathematical rules account for every physical process and every connection between systems, the whole of physical reality forms one mathematical structure with no external physical environment. This remains true for infinitely many universes.

**Composition** shows how one structure can retain the behaviour of all its parts. **Totality** shows why an additional actual universe would already belong to the whole. **Section 8** uses the same physical history to show how classical truth operations apply across systems and why their jointly satisfied requirements are consistent.

## 1. Combining two systems

Take two independent systems with state spaces $S_0,S_1$ and updates $f_i:S_i\to S_i$. Use one step of each as the comparison interval. Define the combined system by

$$
S=S_0\times S_1,\qquad
F(a,b)=(f_0\times f_1)(a,b)=(f_0(a),f_1(b)).
$$

A single pair $(a,b)$ specifies the joint state at any step, and $F$ updates both coordinates. The original systems remain identifiable inside the combined system. If $\pi_i$ reads coordinate $i$, then

$$
\pi_0(F(a,b))=f_0(a),\qquad
\pi_1(F(a,b))=f_1(b).
$$

**Why this works.** Each coordinate evolves exactly as it did separately. Any other update satisfying these two equations must give the same ordered pair on every input. Thus the two component rules determine a unique independent update on the product.

For example, let one counter advance by one and the other by two. Their combined evolution is

$$
(0,0)\longmapsto(1,2)\longmapsto(2,4)\longmapsto(3,6)\longmapsto\cdots
$$

## 2. Combining infinitely many systems

Let $I$ be any index set. For each $i\in I$, take a state space $S_i$ and an update $f_i:S_i\to S_i$. Supply a starting state $x^0=(x_i^0)_{i\in I}$ so the joint state space is inhabited. Define

$$
S=\prod_{i\in I}S_i,\qquad
F:S\to S,\qquad
F(x)_i=f_i(x_i).
$$

A state is one assignment $i\mapsto x_i$. The right side gives a valid state in $S_i$ for each $i$, so it defines one element of $S$. Two assignments agreeing at every index are equal. This proves existence and uniqueness of the combined update for any size of $I$.

The same coordinate formula also determines the evolution at every finite stage. For every $n\in\mathbb N$,

$$
\boxed{\pi_i(F^n(x))=f_i^n(\pi_i(x)).}
$$

**Proof.** At $n=0$ both sides equal $x_i$. If the equation holds at $n$, applying the coordinate rule once more gives $f_i(f_i^n(x_i))=f_i^{n+1}(x_i)$. $\square$

### The same two counters inside an infinite system

Take $I=\mathbb N=\{0,1,2,\ldots\}$, $S_i=\mathbb N$ and $f_i(k)=k+(i+1)$. Starting with every counter at zero gives

$$
\begin{aligned}
x^0&=(0,0,0,0,\ldots),\\
F(x^0)&=(1,2,3,4,\ldots),\\
F^2(x^0)&=(2,4,6,8,\ldots),\\
F^n(x^0)&=(n,2n,3n,4n,\ldots).
\end{aligned}
$$

The first two coordinates reproduce Section 1 exactly. More strongly, split the entire sequence into the first pair and the remaining sequence.

$$
B(x)=\big((x_0,x_1),(x_2,x_3,\ldots)\big).
$$

Joining the pair back to the front recovers every coordinate, so $B$ is reversible. Let $F_{01}$ update the first pair and let $F_{\mathrm{tail}}(y)_j=f_{j+2}(y_j)$. Then

$$
B(F(x))=(F_{01}\times F_{\mathrm{tail}})(B(x)).
$$

Both sides have the same first pair and the same entry at every position of the tail. **Combining the pair with the entire remaining family gives exactly the same dynamics as combining all the systems at once.** There is no last index to reach. The formula defines a mathematical update without requiring a machine to finish infinitely many instructions.

## 3. Interacting, overlapping and nested systems

When the components interact, the isolated rules alone need not determine their joint behaviour. Specify each output from the relevant joint input. For two systems this gives

$$
F(a,b)=\big(g_0(a,b),g_1(a,b)\big).
$$

For any family, let $D\subseteq\prod_i S_i$ contain the admissible joint states. Include shared variables, correlations and constraints in the state description. Given coordinate rules $g_i:D\to S_i$, the exact test for a joint update on $D$ is

$$
\boxed{\forall x\in D,\quad (g_i(x))_{i\in I}\in D.}
$$

**Proof.** If a joint update exists, its output lies in $D$. Conversely, if the test holds, the tuple of prescribed outputs defines the update on $D$. Its coordinates determine it uniquely. $\square$

For example, if two coordinates describe the same bit, $D=\{(0,0),(1,1)\}$. Flipping only the first coordinate gives $(1,0)$ on input $(0,0)$, violating the constraint. Flipping both respects it.

A list of separate quantum states can omit information carried by a joint state. In that case include the joint information or work directly on a joint space. The construction in Section 5 also allows different clocks and probabilistic laws.

### Every finite level can be open

Place a bit at each integer position. Move every bit one place to the right, so $F(x)_i=x_{i-1}$. Each window $[-n,n]$ receives a bit from outside its left edge and passes a bit beyond its right edge. Yet the whole line $\mathbb Z$ contains every source and destination. The inverse is $F^{-1}(y)_i=y_{i+1}$.

The same boundary argument works for the original nested example $U_n=\{0,\ldots,n\}$ with edges $k\to k+1$. The edge $n\to n+1$ leaves $U_n$, but

$$
\bigcup_{n\ge 0}U_n=\mathbb N,\qquad
\forall k\in\mathbb N,\quad k+1\in\mathbb N.
$$

There is no largest level. Every level is open and the whole is closed.

## 4. Physical totality and closure

Fix a complete physical history $h$. Let $X$ be a type of candidate physical participants, including systems, events and joint configurations. Write $A_h(x)$ when $x$ is physically real at some stage of $h$. A domain is a predicate on $X$. This restricts all membership statements to a specified type.

$$
\operatorname{Total}_h(\Omega_h)\iff
\forall x\in X,\quad [x\in\Omega_h\iff A_h(x)].
$$

Under P1's premise that everything real is physical, this covers all reality in that history. Membership is independent of any observer. If a universe first appears at a later stage, the full history includes its appearance and subsequent existence. Apply the same argument separately to each history under consideration.

Write $U_{h,i}$ for the participants in universe $i$. Write $K_h(p,t,x,y)$ for a physical relation from $x$ to $y$ under process $p$ in case $t$. A case specifies the relevant conditions, including a stage or joint input where needed. For probabilistic laws, it can include a claim about an outcome probability. The following assumptions state which participants are real.

$$
\begin{aligned}
\operatorname{Parts}_h&\iff
\forall i,x,\quad x\in U_{h,i}\Rightarrow A_h(x),\\
\operatorname{Endpoints}_h&\iff
\forall p,t,x,y,\quad K_h(p,t,x,y)\Rightarrow A_h(x)\land A_h(y).
\end{aligned}
$$

**An additional universe.** Define $\operatorname{Actual}_h(V)$ to mean $\forall x\in V,\ A_h(x)$. Under totality,

$$
\operatorname{Actual}_h(V)\Rightarrow V\subseteq\Omega_h
\Rightarrow \boxed{\Omega_h\cup V=\Omega_h}.
$$

Each member of $V$ is real and therefore already belongs to $\Omega_h$. This holds even if $V$ is disconnected from every universe we can observe. Call this property $\operatorname{Absorbs}_h(\Omega_h)$.

**An external interaction.** Physical closure means that no physical relation crosses the boundary in either direction.

$$
\operatorname{Closed}_h(\Omega_h)\iff
\forall p,t,x,y,\quad K_h(p,t,x,y)
\Rightarrow(x\in\Omega_h\iff y\in\Omega_h).
$$

If an interaction crossed the boundary, one endpoint would be outside $\Omega_h$. Both endpoints are actual by $\operatorname{Endpoints}_h$. Totality places both inside, a contradiction. This proof uses no assumption about computability or mathematical laws.

## 5. Combining all physical laws into one structure

Let $P$ index all elementary physical processes, including joint processes and connections between universes. For the fixed history, choose a proposed assignment $\sigma:P\to G$ of processes to candidate laws. Write $M(g)$ when $g$ is a mathematical law specified independently of the results it is meant to explain. The law $L_g(t,x,y)$ uses the physical input and output roles fixed for that case.

### The construction

Form a single relation with a process index.

$$
R_\sigma(p,t,x,y)\iff L_{\sigma(p)}(t,x,y).
$$

Equivalently, treating each law as a set of triples, the relation is

$$
R_\sigma=\bigcup_{p\in P}\big(\{p\}\times L_{\sigma(p)}\big).
$$

Fixing the first coordinate to $p$ recovers exactly $L_{\sigma(p)}$. This works for two laws, infinitely many laws or different laws in disconnected universes. An interaction between two universes has its own entry. At this stage $R_\sigma$ is a candidate relation on the ambient type $X$. We can construct it even if its physical predictions turn out to be wrong.

### The physical premise

The assignment passes the coverage test precisely when each proposed rule is mathematical and agrees with the actual physical relation throughout its domain.

$$
\begin{aligned}
\operatorname{Cover}_h(\sigma)\iff\forall p\in P\;\big[
&M(\sigma(p))\\
&{}\land\forall t,x,y\,
(K_h(p,t,x,y)\iff L_{\sigma(p)}(t,x,y))\big].
\end{aligned}
$$

The assembled structure can still give the wrong physical prediction. For example, assigning the identity rule to a counter that advances by one gives a well-defined relation, but fails coverage on input zero. Establishing coverage outside the observer's domain is a separate physical claim.

### Faithfulness and the converse

For a **fixed assignment** $\sigma$, define $\operatorname{OneMath}_h(\Omega_h,\sigma)$ to mean that every $U_{h,i}$ lies in $\Omega_h$ and there exists one relation $R$ satisfying all three conditions.

1. Each assigned rule is mathematical and the section $R_p$ equals $L_{\sigma(p)}$.
2. For every case, $R(p,t,x,y)\iff K_h(p,t,x,y)$.
3. Every pair of endpoints in $R$ belongs to $\Omega_h$.

Assume totality, parts and endpoints. If coverage holds, choose $R=R_\sigma$. The definition gives the required sections, coverage supplies agreement, and totality places the participants inside $\Omega_h$. Conversely, any such $R$ agrees both with the assigned laws and with $K_h$, so coverage follows for that assignment. A different assignment may pass even if the first one fails.

Once the test passes, the entire relation lies within the physical domain. The resulting structure is

$$
\mathcal M_h=\big(\Omega_h,(U_{h,i})_{i\in I},R_\sigma\big).
$$

Under P1's physical-role premise, the configurations, relations and dynamics captured here exhaust the physical structure.

## 6. Why the mathematical operation survives beyond the observer

**The physical steps execute the computation. Halting marks the result of the run. The steps already perform their mathematical operations before that result is registered.**

### 6.1. From the class of runs to an individual step

Fix a conscious agent $a$ and a physically admissible history $h$. Let $\mathcal Q_{a,h}$ contain the P1 runs leading to an effect on $a$. Write $k\in\operatorname{Stp}(Q)$ when the physical interaction $k$ occurs as a step of run $Q$.

Use the causal clause of the agent's reality predicate and the following two premises.

1. **Causal coverage.** Every interaction $k$ that affects the agent directly or indirectly in $h$ belongs to at least one run in $\mathcal Q_{a,h}$.
2. **P1's class premise.** Each such run reaches a result. Its method $m_Q$ computes some Turing-computable function $f$. The function may differ between methods and may be unknown to the agent.

Choose any such $k$. The first premise supplies $Q$. Applying the second premise to that same run gives

$$
\exists Q\in\mathcal Q_{a,h}\;\exists f\in S,\quad
k\in\operatorname{Stp}(Q)\land\operatorname{Obt}(m_Q,f),
$$

where $S$ is the class of Turing-computable functions. For a possible influence, use the history in which it occurs. This proves participation for the whole class without requiring a separate algorithm for each interaction.

### 6.2. Why an implementing step is mathematical

**Physical implementation premise.** In P1's physical-role account, the configurations and transitions of the physical system actually execute the method's instructions. Each implementing step has a definite role in the method across the inputs to which that instruction applies.

Let $T_m(j,z)$ be the mathematical transition rule of method $m$ at instruction $j$. The case $z$ records the relevant input state, conditions and proposed output. It can also encode a probability statement. Let $D_k(z)$ describe the physical behaviour of step $k$ in those same roles.

If $k$ executes instruction $j$ of $m_Q$, the implementation premise gives

$$
\forall z,\qquad D_k(z)\iff T_{m_Q}(j,z).
$$

**Derivation.** Fix the instruction label $j$ in the method's transition rule. This gives a mathematical relation $z\mapsto T_{m_Q}(j,z)$. The displayed equivalence shows that the physical step realises this very relation. Hence **the physical step performs a mathematical operation in the computation**. The proof uses its role in executing the method. It requires no separate halting event for $k$.

### 6.3. The same operation beyond the agent's reality

Let $p$ be a physical process outside the agent's causal reach. Suppose it has the same dynamics as $k$ with the same physical input and output roles, expressed in common coordinates. Then

$$
\underbrace{D_p(z)\iff D_k(z)}_{\text{same physical operation}}
\qquad\text{and}\qquad
\underbrace{D_k(z)\iff T_{m_Q}(j,z)}_{\text{implementation}}
$$

give, for every relevant case,

$$
\boxed{D_p(z)\iff T_{m_Q}(j,z).}
$$

The process outside the observer's reach therefore realises the same mathematical operation. The proof never invokes a measurement or a halt for $p$.

For example, a recorded counter may stop after five increments while a second counter continues indefinitely. Both execute $n\mapsto n+1$ at each increment. For matched deterministic updates $F,H$ with a role-preserving correspondence $V$, induction gives

$$
H\circ V=V\circ F\quad\Longrightarrow\quad H^n\circ V=V\circ F^n
$$

for every finite $n$, with no final step required.

### 6.4. From the shared processes to totality

**Shared-process premise.** Every fundamental process and coupling in the totality has a matching implementing step in the class above. A step already in the class can match itself. This is the physical claim that extends the argument beyond the observer.

Write $\rho_p(t,x,y)$ for the independently specified mathematical encoding of the physical roles of $p$. It must faithfully translate the physical cases of Section 5, so $K_h(p,t,x,y)\iff D_p(\rho_p(t,x,y))$.

For each $p$, choose the method and instruction supplied by the match. Assign it the law

$$
L_{\sigma(p)}(t,x,y)=T_{m_Q}\big(j,\rho_p(t,x,y)\big).
$$

By Section 6.3 this law agrees with $K_h$ in every case. Since $p$ was arbitrary, this proves $\operatorname{Cover}_h(\sigma)$ under the stated premises. Section 7 now gives one closed mathematical system, even if some processes continue forever. Selecting a law for each process requires no single algorithm that computes the whole of reality.

## 7. The combined predicate

$$
\begin{aligned}
\operatorname{ClosedMath}_h(\Omega_h,\sigma)\iff{}&
\operatorname{Total}_h(\Omega_h)\\
&{}\land\operatorname{OneMath}_h(\Omega_h,\sigma)\\
&{}\land\operatorname{Closed}_h(\Omega_h)\\
&{}\land\operatorname{Absorbs}_h(\Omega_h).
\end{aligned}
$$

Sections 4 and 5 give the following criterion for a fixed history and assignment.

$$
\begin{gathered}
\operatorname{Total}_h(\Omega_h)\land\operatorname{Parts}_h
\land\operatorname{Endpoints}_h\\
\Downarrow\\
\boxed{\operatorname{ClosedMath}_h(\Omega_h,\sigma)
\iff\operatorname{Cover}_h(\sigma).}
\end{gathered}
$$

**Conclusion.** If the proposed laws cover all physical processes and connections, reality in its totality forms one closed mathematical structure, even if it contains infinitely many universes. Every level in a hierarchy can be open. Any further actual universe already belongs to the totality.

“One” refers to a structure that retains all the component rules and their connections. The conclusion leaves open whether one compact law, one Turing algorithm or one global unitary evolution describes them all.

## 8. Why classical logic applies across the totality

**A claim about one interaction keeps the same truth value wherever that interaction enters the argument.** If two systems share a bit, as in Section 3, the statement “the shared bit is 1 after this update” concerns one bit at one stage. Both systems must use the same value for that statement. A later flip changes the stage and gives us a different statement.

### 8.1. One physical history supplies the values

Let $\mathcal H$ be the family of histories under consideration, including the actual history $h_\ast$. For a fully specified case $e=(p,t,x,y)$, let $E_e$ say that process $p$ relates $x$ to $y$ under conditions $t$.

**Physical-role premise.** In each fixed history, every elementary claim about a fully specified physical case has one of two statuses. The relation holds or it does not. Negation reverses that status. Conjunction requires both claims to hold. These roles stay the same across all processes and couplings in $\Omega_h$.

Write the two statuses as $1$ and $0$. The physical relation of Section 4 supplies the value.

$$
v_h(E_e)=
\begin{cases}
1 & \text{if } K_h(p,t,x,y),\\
0 & \text{otherwise}.
\end{cases}
$$

The case $t$ fixes what is being asserted. For example, “the probability of this outcome is $1/2$” can be true or false. The probability belongs to the outcome. The truth value belongs to the claim. Neither depends on whether the observer knows the answer.

Section 5 gives $R_\sigma(p,t,x,y)\iff K_h(p,t,x,y)$ under coverage. Thus the mathematical rule and the physical interaction give the same answer for every case, including an interaction between different systems.

### 8.2. From arithmetic operations to classical logic

Section 8 of the [quantum computing predicate](P1-QUANTUM-COMPUTING-PREDICATE.md) gives two arithmetic operations on bits. Taking the lowest bit of the successor exchanges $0$ and $1$. Multiplication returns $1$ exactly when both inputs are $1$. These are precisely the two roles above.

For any statements $A,B$, put $u=v_h(A)$ and $w=v_h(B)$. Applying those operations gives

$$
\begin{aligned}
v_h(\neg A)&=(u+1)\bmod 2=1-u,\\
v_h(A\land B)&=uw,\\
v_h(A\lor B)&=1-(1-u)(1-w),\\
v_h(A\to B)&=1-u(1-w).
\end{aligned}
$$

The last two lines follow by writing disjunction as $\neg(\neg A\land\neg B)$ and implication as $\neg(A\land\neg B)$. Each operation returns a bit, so the same equations apply again to the next compound statement. For quantified claims, a universal statement holds when every instance in its stated domain holds, and an existential statement holds when some instance does.

**Why the result is global.** The equations depend only on the two truth values. $A$ can concern a computation in one system and $B$ an interaction in another. Since $u$ is either $0$ or $1$, we have $u(1-u)=0$. Consequently,

$$
\boxed{
v_h(A\lor\neg A)=1,\qquad
v_h(A\land\neg A)=0,\qquad
v_h(\neg\neg A)=v_h(A).
}
$$

This establishes excluded middle, non-contradiction and double negation for every statement formed in this way. The same classical truth rules apply throughout the totality, including to processes outside the observer's reach.

### 8.3. Global compatibility

Let $\Gamma_i$ collect the physical requirements of system $i$ and $\Gamma_J$ the requirements governing their connections. Define the full collection and the histories satisfying it by

$$
\Gamma=\Gamma_J\cup\bigcup_{i\in I}\Gamma_i,\qquad
W_\Gamma=\{h\in\mathcal H:\ \forall A\in\Gamma,\ v_h(A)=1\}.
$$

The compatibility predicate and its negation are

$$
\begin{aligned}
\operatorname{Compatible}(\Gamma)
&\iff W_\Gamma\ne\varnothing\\
&\iff \exists h\in\mathcal H\ \forall A\in\Gamma,\ v_h(A)=1,\\
\neg\operatorname{Compatible}(\Gamma)
&\iff \forall h\in\mathcal H\ \exists A\in\Gamma,\ v_h(A)=0.
\end{aligned}
$$

**One history must satisfy all the requirements together.** For the laws in Section 5, the actual history $h_\ast$ supplies this witness. Under $\operatorname{Cover}_{h_\ast}(\sigma)$, every requirement $E_e\leftrightarrow L_{\sigma(p)}(t,x,y)$ holds in that same history. The process index includes the couplings, so the witness covers the interactions as well as the individual systems.

For the shared bit in Section 3, both systems can satisfy the requirement that the bit flips from $0$ to $1$. If one requires it to finish at $1$ and the other requires that very bit to finish at $0$ in the same update, no joint history satisfies both requirements.

Suppose we learn of further processes with requirements $\Delta$. Then

$$
W_{\Gamma\cup\Delta}=W_\Gamma\cap W_\Delta.
$$

If the further requirements hold in the actual history, $h_\ast$ remains in the intersection. Every classical identity from Section 8.2 holds at each remaining history. This is why additional compatible processes preserve the classical laws even when the family of systems is infinite.

### 8.4. Consistency and the connection to P3

Use the derivations of P2. Write $\Gamma\vdash A$ when a finite derivation from $\Gamma$ yields $A$. Write $\operatorname{PreservesTruth}$ when each allowed inference step takes true premises to a true conclusion in the same history. For example, if $A$ and $A\to B$ both have value $1$, the implication equation in Section 8.2 forces $v_h(B)=1$.

$$
\begin{gathered}
\operatorname{Compatible}(\Gamma)\land\operatorname{PreservesTruth}\\
\Downarrow\\
\boxed{\neg\exists A\ \big[(\Gamma\vdash A)\land(\Gamma\vdash\neg A)\big].}
\end{gathered}
$$

**Proof.** Choose $h\in W_\Gamma$. Every starting assertion is true in $h$. A subsystem may use only some of the allowed rules. Each rule it uses still preserves truth in $h$, so induction on the length of a derivation gives $v_h(A)=1$ for every derived $A$. If both $A$ and $\neg A$ were derivable, $v_h(A)$ and $1-v_h(A)$ would both equal $1$. This is impossible. $\square$

**Explosion in P3.** From $A$ one can infer $A\lor B$. Together with $\neg A$ this yields any $B$. Yet $A\land\neg A$ has value $0$ in the common history, so a truth-preserving derivation cannot produce every sentence. The common history thus supplies the nontriviality required by P3.
---
# Conclusion:
Under P1's physical-role and coverage premises, the whole structure uses one classical interpretation of its physical claims. The actual history satisfies the covered requirements together. Truth-preserving deductions from those requirements are therefore consistent.

### Closed Quantum System and Unitary Evolution

Since the mathematical dynamics identified in P1 are quantum mechanical and extend throughout the closed mathematical totality under the shared-process and coverage premises, reality in its totality constitutes a single closed quantum system.

Any additional physical universe, subsystem or interaction would itself belong to that totality. Consequently, no external physical environment exists relative to the totality.

Under the standard quantum-mechanical postulate governing closed systems, reality therefore evolves globally through unitary evolution.

$$
|\Psi(t_2)\rangle=U(t_2,t_1)|\Psi(t_1)\rangle
$$

where

$$
U^\dagger U=UU^\dagger=I.
$$

**Individual subsystems may be open relative to one another while reality in its totality remains a single closed quantum system governed by unitary evolution, regardless of whether its physical extent is finite or infinite.**