# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Militaru’s Question Four on full rack and quandle automorphism groups

## Original statement

    Does there exist a group $G$ and a rack $X$ such that $G \cong \operatorname{Aut}(X)$ and, for every quandle $Y$, $G \not\cong \operatorname{Aut}(Y)$?

## Source or original work

    Gigel Militaru, Which groups are automorphism groups of racks? First preprint version, December 2026, Section Four, page sixteen, Question Four.

## Definitions and assumptions

    The group and the carriers of racks and quandles may be finite or infinite.
    
    A rack is a set $X$ equipped with a binary operation $\triangleleft$. For each $z\in X$, the right translation $x\mapsto x\triangleleft z$ is bijective and satisfies
    $$(x\triangleleft y)\triangleleft z=(x\triangleleft z)\triangleleft(y\triangleleft z)\qquad\text{for all }x,y\in X.$$
    A quandle is a rack that also satisfies $x\triangleleft x=x$ for every $x\in X$.
    
    For either structure, $\operatorname{Aut}(X)$ is the full group under composition of bijections $f\colon X\to X$ satisfying $f(x\triangleleft y)=f(x)\triangleleft f(y)$ for all $x,y\in X$. The isomorphisms in the question are group isomorphisms.
