# P1 — Reality as One Closed Mathematical System

## Claim

If independently specified mathematical rules account for every physical process and every connection between systems, the whole of physical reality forms one mathematical structure with no external physical environment. This remains true for infinitely many universes.

Composition shows how one structure can retain the behaviour of all its parts. Totality shows why an additional actual universe would already belong to the whole.

Section 8 uses the same physical history to show how classical truth operations apply across systems and why their jointly satisfied requirements are consistent.

---

## 1. Combining Two Systems

Take two independent systems with state spaces S₀, S₁ and updates fᵢ : Sᵢ → Sᵢ.

Use one step of each as the comparison interval.

Define the combined system by

> **S = S₀ × S₁**
>
> **F(a,b) = (f₀ × f₁)(a,b) = (f₀(a),f₁(b))**

A single pair (a,b) specifies the joint state at any step, and F updates both coordinates.

The original systems remain identifiable inside the combined system.

If πᵢ reads coordinate i, then

> π₀(F(a,b)) = f₀(a)
>
> π₁(F(a,b)) = f₁(b)

### Why This Works

Each coordinate evolves exactly as it did separately.

Any other update satisfying these two equations must give the same ordered pair on every input.

Thus the two component rules determine a unique independent update on the product.

For example, let one counter advance by one and the other by two.

Their combined evolution is

> **(0,0) ↦ (1,2) ↦ (2,4) ↦ (3,6) ↦ ⋯**

---

## 2. Combining Infinitely Many Systems

Let I be any index set.

For each i ∈ I, take a state space Sᵢ and an update fᵢ : Sᵢ → Sᵢ.

Supply a starting state x⁰ = (xᵢ⁰)<sub>i∈I</sub> so the joint state space is inhabited.

Define

> **S = ∏<sub>i∈I</sub> Sᵢ**
>
> **F : S → S**
>
> **F(x)ᵢ = fᵢ(xᵢ)**

A state is one assignment i ↦ xᵢ.

The right side gives a valid state in Sᵢ for each i, so it defines one element of S.

Two assignments agreeing at every index are equal.

This proves existence and uniqueness of the combined update for any size of I.

The same coordinate formula also determines the evolution at every finite stage.

For every n ∈ ℕ,

> **πᵢ(Fⁿ(x)) = fᵢⁿ(πᵢ(x))**

### Proof

At n = 0 both sides equal xᵢ.

If the equation holds at n, applying the coordinate rule once more gives

> fᵢ(fᵢⁿ(xᵢ)) = fᵢ<sup>n+1</sup>(xᵢ)

**∎**

### The Same Two Counters Inside an Infinite System

Take

> I = ℕ = {0,1,2,…}

> Sᵢ = ℕ

> fᵢ(k) = k + (i + 1)

Starting with every counter at zero gives

> x⁰ = (0,0,0,0,…)
>
> F(x⁰) = (1,2,3,4,…)
>
> F²(x⁰) = (2,4,6,8,…)
>
> Fⁿ(x⁰) = (n,2n,3n,4n,…)

The first two coordinates reproduce Section 1 exactly.

More strongly, split the entire sequence into the first pair and the remaining sequence.

> **B(x) = ((x₀,x₁),(x₂,x₃,…))**

Joining the pair back to the front recovers every coordinate, so B is reversible.

Let F<sub>01</sub> update the first pair and let

> F<sub>tail</sub>(y)<sub>j</sub> = f<sub>j+2</sub>(y<sub>j</sub>)

Then

> **B(F(x)) = (F<sub>01</sub> × F<sub>tail</sub>)(B(x))**

Both sides have the same first pair and the same entry at every position of the tail.

Combining the pair with the entire remaining family gives exactly the same dynamics as combining all the systems at once.

There is no last index to reach.

The formula defines a mathematical update without requiring a machine to finish infinitely many instructions.

---

## 3. Interacting, Overlapping and Nested Systems

When the components interact, the isolated rules alone need not determine their joint behaviour.

Specify each output from the relevant joint input.

For two systems this gives

> **F(a,b) = (g₀(a,b),g₁(a,b))**

For any family, let

> D ⊆ ∏ᵢ Sᵢ

contain the admissible joint states.

Include shared variables, correlations and constraints in the state description.

Given coordinate rules

> gᵢ : D → Sᵢ

the exact test for a joint update on D is

> **∀x ∈ D, (gᵢ(x))<sub>i∈I</sub> ∈ D**

### Proof

If a joint update exists, its output lies in D.

Conversely, if the test holds, the tuple of prescribed outputs defines the update on D.

Its coordinates determine it uniquely.

**∎**

### Example

If two coordinates describe the same bit,

> D = {(0,0),(1,1)}

Flipping only the first coordinate gives (1,0) on input (0,0), violating the constraint.

Flipping both respects it.

A list of separate quantum states can omit information carried by a joint state.

In that case include the joint information or work directly on a joint space.

The construction in Section 5 also allows different clocks and probabilistic laws.

### Every Finite Level Can Be Open

Place a bit at each integer position.

Move every bit one place to the right, so

> F(x)ᵢ = xᵢ₋₁

Each window [−n,n] receives a bit from outside its left edge and passes a bit beyond its right edge.

Yet the whole line ℤ contains every source and destination.

The inverse is

> F⁻¹(y)ᵢ = yᵢ₊₁

The same boundary argument works for the original nested example

> Uₙ = {0,…,n}

with edges

> k → k + 1

The edge n → n + 1 leaves Uₙ, but

> **⋃<sub>n≥0</sub> Uₙ = ℕ**

and

> **∀k ∈ ℕ, k + 1 ∈ ℕ**

There is no largest level.

**Every level is open and the whole is closed.**

---

## 4. Physical Totality and Closure

Fix a complete physical history h.

Let X be a type of candidate physical participants, including systems, events and joint configurations.

Write A<sub>h</sub>(x) when x is physically real at some stage of h.

A domain is a predicate on X. This restricts all membership statements to a specified type.

### The Totality Predicate

> **Total<sub>h</sub>(Ω<sub>h</sub>) ⇔ ∀x ∈ X [x ∈ Ω<sub>h</sub> ⇔ A<sub>h</sub>(x)]**

Under P1's premise that everything real is physical, this covers all reality in that history.

Membership is independent of any observer.

If a universe first appears at a later stage, the full history includes its appearance and subsequent existence.

Apply the same argument separately to each history under consideration.

### Physical Participants and Relations

Write U<sub>h,i</sub> for the participants in universe i.

Write K<sub>h</sub>(p,t,x,y) for a physical relation from x to y under process p in case t.

A case specifies the relevant conditions, including a stage or joint input where needed.

For probabilistic laws, it can include a claim about an outcome probability.

The following assumptions state which participants are real.

> **Parts<sub>h</sub> ⇔ ∀i,x [x ∈ U<sub>h,i</sub> ⇒ A<sub>h</sub>(x)]**

> **Endpoints<sub>h</sub> ⇔ ∀p,t,x,y [K<sub>h</sub>(p,t,x,y) ⇒ A<sub>h</sub>(x) ∧ A<sub>h</sub>(y)]**

### An Additional Universe

Define Actual<sub>h</sub>(V) to mean

> **Actual<sub>h</sub>(V) ⇔ ∀x ∈ V, A<sub>h</sub>(x)**

Under totality,

> Actual<sub>h</sub>(V)
>
> ⇒ V ⊆ Ω<sub>h</sub>
>
> ⇒ **Ω<sub>h</sub> ∪ V = Ω<sub>h</sub>**

Each member of V is real and therefore already belongs to Ω<sub>h</sub>.

This holds even if V is disconnected from every universe we can observe.

Call this property

> **Absorbs<sub>h</sub>(Ω<sub>h</sub>)**

### An External Interaction

Physical closure means that no physical relation crosses the boundary in either direction.

> **Closed<sub>h</sub>(Ω<sub>h</sub>) ⇔**
>
> ∀p,t,x,y [K<sub>h</sub>(p,t,x,y) ⇒ (x ∈ Ω<sub>h</sub> ⇔ y ∈ Ω<sub>h</sub>)]

If an interaction crossed the boundary, one endpoint would be outside Ω<sub>h</sub>.

Both endpoints are actual by Endpoints<sub>h</sub>.

Totality places both inside, a contradiction.

This proof uses no assumption about computability or mathematical laws.

**∎**

---

## 5. Combining All Physical Laws Into One Structure

Let P index all elementary physical processes, including joint processes and connections between universes.

For the fixed history, choose a proposed assignment

> **σ : P → G**

of processes to candidate laws.

Write M(g) when g is a mathematical law specified independently of the results it is meant to explain.

The law L<sub>g</sub>(t,x,y) uses the physical input and output roles fixed for that case.

### The Construction

Form a single relation with a process index.

> **R<sub>σ</sub>(p,t,x,y) ⇔ L<sub>σ(p)</sub>(t,x,y)**

Equivalently, treating each law as a set of triples, the relation is

> **R<sub>σ</sub> = ⋃<sub>p∈P</sub> ({p} × L<sub>σ(p)</sub>)**

Fixing the first coordinate to p recovers exactly L<sub>σ(p)</sub>.

This works for two laws, infinitely many laws or different laws in disconnected universes.

An interaction between two universes has its own entry.

At this stage R<sub>σ</sub> is a candidate relation on the ambient type X.

We can construct it even if its physical predictions turn out to be wrong.

### The Physical Premise

The assignment passes the coverage test precisely when each proposed rule is mathematical and agrees with the actual physical relation throughout its domain.

> **Cover<sub>h</sub>(σ) ⇔ ∀p ∈ P [**
>
> M(σ(p))  
> ∧ ∀t,x,y (K<sub>h</sub>(p,t,x,y) ⇔ L<sub>σ(p)</sub>(t,x,y))
>
> **]**

The assembled structure can still give the wrong physical prediction.

For example, assigning the identity rule to a counter that advances by one gives a well-defined relation, but fails coverage on input zero.

Establishing coverage outside the observer's domain is a separate physical claim.

### Faithfulness and the Converse

For a fixed assignment σ, define OneMath<sub>h</sub>(Ω<sub>h</sub>,σ) to mean that every U<sub>h,i</sub> lies in Ω<sub>h</sub> and there exists one relation R satisfying all three conditions.

1. Each assigned rule is mathematical and the section R<sub>p</sub> equals L<sub>σ(p)</sub>.
2. For every case, R(p,t,x,y) ⇔ K<sub>h</sub>(p,t,x,y).
3. Every pair of endpoints in R belongs to Ω<sub>h</sub>.

Assume totality, parts and endpoints.

If coverage holds, choose

> R = R<sub>σ</sub>

The definition gives the required sections, coverage supplies agreement, and totality places the participants inside Ω<sub>h</sub>.

Conversely, any such R agrees both with the assigned laws and with K<sub>h</sub>, so coverage follows for that assignment.

A different assignment may pass even if the first one fails.

Once the test passes, the entire relation lies within the physical domain.

The resulting structure is

> **ℳ<sub>h</sub> = (Ω<sub>h</sub>, (U<sub>h,i</sub>)<sub>i∈I</sub>, R<sub>σ</sub>)**

Under P1's physical-role premise, the configurations, relations and dynamics captured here exhaust the physical structure.

---

## 6. Why the Mathematical Operation Survives Beyond the Observer

The physical steps execute the computation.

Halting marks the result of the run.

**The steps already perform their mathematical operations before that result is registered.**

### 6.1. From the Class of Runs to an Individual Step

Fix a conscious agent a and a physically admissible history h.

Let 𝒬<sub>a,h</sub> contain the P1 runs leading to an effect on a.

Write

> k ∈ Stp(Q)

when the physical interaction k occurs as a step of run Q.

Use the causal clause of the agent's reality predicate and the following two premises.

#### Causal Coverage

Every interaction k that affects the agent directly or indirectly in h belongs to at least one run in 𝒬<sub>a,h</sub>.

#### P1's Class Premise

Each such run reaches a result.

Its method m<sub>Q</sub> computes some Turing-computable function f.

The function may differ between methods and may be unknown to the agent.

Choose any such k.

The first premise supplies Q.

Applying the second premise to that same run gives

> **∃Q ∈ 𝒬<sub>a,h</sub>, ∃f ∈ S,**
>
> **k ∈ Stp(Q) ∧ Obt(m<sub>Q</sub>,f)**

where S is the class of Turing-computable functions.

For a possible influence, use the history in which it occurs.

This proves participation for the whole class without requiring a separate algorithm for each interaction.

### 6.2. Why an Implementing Step Is Mathematical

#### Physical Implementation Premise

In P1's physical-role account, the configurations and transitions of the physical system actually execute the method's instructions.

Each implementing step has a definite role in the method across the inputs to which that instruction applies.

Let T<sub>m</sub>(j,z) be the mathematical transition rule of method m at instruction j.

The case z records the relevant input state, conditions and proposed output.

It can also encode a probability statement.

Let D<sub>k</sub>(z) describe the physical behaviour of step k in those same roles.

If k executes instruction j of m<sub>Q</sub>, the implementation premise gives

> **∀z, D<sub>k</sub>(z) ⇔ T<sub>m<sub>Q</sub></sub>(j,z)**

#### Derivation

Fix the instruction label j in the method's transition rule.

This gives a mathematical relation

> z ↦ T<sub>m<sub>Q</sub></sub>(j,z)

The displayed equivalence shows that the physical step realises this very relation.

Hence the physical step performs a mathematical operation in the computation.

The proof uses its role in executing the method.

It requires no separate halting event for k.

**∎**

### 6.3. The Same Operation Beyond the Agent's Reality

Let p be a physical process outside the agent's causal reach.

Suppose it has the same dynamics as k with the same physical input and output roles, expressed in common coordinates.

Then

**Same physical operation**

> D<sub>p</sub>(z) ⇔ D<sub>k</sub>(z)

**Implementation**

> D<sub>k</sub>(z) ⇔ T<sub>m<sub>Q</sub></sub>(j,z)

Together, these give, for every relevant case,

> **D<sub>p</sub>(z) ⇔ T<sub>m<sub>Q</sub></sub>(j,z)**

The process outside the observer's reach therefore realises the same mathematical operation.

The proof never invokes a measurement or a halt for p.

#### Example

A recorded counter may stop after five increments while a second counter continues indefinitely.

Both execute

> **n ↦ n + 1**

at each increment.

For matched deterministic updates F,H with a role-preserving correspondence V, induction gives

> **H ∘ V = V ∘ F**
>
> **⇒ Hⁿ ∘ V = V ∘ Fⁿ**

for every finite n, with no final step required.

### 6.4. From the Shared Processes to Totality

#### Shared-Process Premise

Every fundamental process and coupling in the totality has a matching implementing step in the class above.

A step already in the class can match itself.

This is the physical claim that extends the argument beyond the observer.

Write ρ<sub>p</sub>(t,x,y) for the independently specified mathematical encoding of the physical roles of p.

It must faithfully translate the physical cases of Section 5, so

> **K<sub>h</sub>(p,t,x,y) ⇔ D<sub>p</sub>(ρ<sub>p</sub>(t,x,y))**

For each p, choose the method and instruction supplied by the match.

Assign it the law

> **L<sub>σ(p)</sub>(t,x,y) = T<sub>m<sub>Q</sub></sub>(j,ρ<sub>p</sub>(t,x,y))**

By Section 6.3 this law agrees with K<sub>h</sub> in every case.

Since p was arbitrary, this proves

> **Cover<sub>h</sub>(σ)**

under the stated premises.

Section 7 now gives one closed mathematical