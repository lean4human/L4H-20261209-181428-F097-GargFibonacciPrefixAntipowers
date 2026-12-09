# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Garg’s Fibonacci Prefix Antipower Conjecture (Conjecture 18)

## Original statement

    For every integer $n\ge 1$ for which $F_n$ is even, put $K=F_n-1$ and $L=F_n/2+F_{n-1}$. Prove that the length-$KL$ prefix of the Fibonacci word $f$ is a $K$-antipower with block length $L$. Equivalently, the blocks $B_j=(f_{jL},f_{jL+1},\ldots,f_{(j+1)L-1})$ for $0\le j<K$ are pairwise distinct.

## Source or original work

    Swapnil Garg, Antipowers in Uniform Morphic Words and the Fibonacci Word, Discrete Mathematics & Theoretical Computer Science 23(3), article 14 (2021), arXiv:1907.10816v4, doi:10.46298/dmtcs.7134. §3, Conjecture 18, printed p. 8 (PDF p. 8), before the conditional liminf bound and Acknowledgements.

## Definitions and assumptions

    The Fibonacci numbers are indexed by $F_0=0$, $F_1=F_2=1$, and $F_{n+2}=F_{n+1}+F_n$ for $n\ge 0$. The Fibonacci word $f=f_0f_1f_2\ldots=0100101001001\ldots$ is the infinite fixed point beginning with $0$ of the substitution $0\mapsto 01$, $1\mapsto 0$. A $k$-antipower is a concatenation of $k$ consecutive, pairwise distinct blocks of the same length.
