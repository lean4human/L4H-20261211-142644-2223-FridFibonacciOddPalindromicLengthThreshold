# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Frid’s conjecture on the first Fibonacci prefix exceeding an odd palindrome budget

## Original statement

    Write $u_n$ for the prefix of length $n$ of the Fibonacci word. For each $k\in\mathbb{N}$, let $M_k$ be the value of the Zeckendorf digit string $(100)^{2k}010$, where the exponent denotes repetition of the block $100$.
    
    Frid suggested that $M_k$ is eventually the least prefix length whose palindromic length exceeds $2k+1$. Does there exist $K\in\mathbb{N}$ such that for every $k\ge K$ both conditions hold?
    
    $$
    \operatorname{PL}(u_{M_k})>2k+1
    \qquad\text{and}\qquad
    \forall n\in\mathbb{N},\quad n<M_k\ \Longrightarrow\ \operatorname{PL}(u_n)\le 2k+1.
    $$

## Source or original work

    Anna E. Frid, Representations of palindromes in the Fibonacci word, Numeration 2018, Paris. Printed page twelve, final paragraph before the references, immediately after Conjecture Two.

## Definitions and assumptions

    Use $\mathbb{N}=\{0,1,2,\ldots\}$. The Fibonacci word is the limit obtained by iterating the substitution $a\mapsto ab$, $b\mapsto a$ from $a$. All prefixes start at its first letter. A digit string $d_m\cdots d_0$ is read with the highest weight on the left and represents $\sum_{i=0}^{m}d_i F_i$, where $F_0=1$, $F_1=2$, and $F_{i+2}=F_{i+1}+F_i$.
    
    The palindromic length $\operatorname{PL}(u)$ is the minimum number of nonempty palindromes whose concatenation is $u$. The empty prefix has palindromic length zero.
