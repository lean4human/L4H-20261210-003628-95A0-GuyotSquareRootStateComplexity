# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Guyot’s Conjecture 2.10 on the upper bound for square-root state complexity

## Original statement

    For a finite alphabet $\Sigma$ and a word $w\in\Sigma^*$, let $\downarrow(w)$ be the language of all scattered subsequences of $w$. Its square-root language is
    $$
    \sqrt{\downarrow(w)}=\{x\in\Sigma^*:xx\preceq w\},
    $$
    where $\preceq$ denotes the scattered subsequence relation. Write $\kappa(L)$ for the number of distinct left quotients of a regular language $L$. For $n\ge 1$, set $c(n)=\lceil n/3\rceil$ and let $\alpha(n)$ be the maximum of $\kappa(\sqrt{\downarrow(w)})$ over finite alphabets and words of length at most $n$.
    
    Is the universal upper bound in Guyot's Conjecture 2.10 true?
    $$
    \forall n\ge 1,\qquad \alpha(n)\le c(n)^2-c(n)+3.
    $$
    Equivalently, for every positive integer $n$, finite alphabet $\Sigma$, and word $w\in\Sigma^*$ with $|w|\le n$, does there exist a complete deterministic finite automaton recognizing $\sqrt{\downarrow(w)}$ with at most $c(n)^2-c(n)+3$ states?

## Source or original work

    Jérôme Guyot, On the State Complexity of Square Root and Substitution for Subword-Closed Languages, arXiv:2407.10355v1, 14 July 2024. §2.2, Conjecture 2.10, PDF and printed p. 10, upper-bound conjunct; Definition 2.7, p. 9, defines α(n). Remark 2.11, p. 10, records the experimental range n ≤ 11.

## Definitions and assumptions

    Words are finite lists of letters, including the empty word. The relation $x\preceq w$ allows deletion of letters while preserving order. The left quotient by $u$ is $L/u=\{v:uv\in L\}$, and $\kappa(L)$ counts the empty quotient whenever it occurs. By the Myhill–Nerode theorem this is the state count of the minimal complete DFA. The Lean expression $(n+2)/3$ uses natural number division and equals $\lceil n/3\rceil$. The alphabet is finite and $n$ is positive.
