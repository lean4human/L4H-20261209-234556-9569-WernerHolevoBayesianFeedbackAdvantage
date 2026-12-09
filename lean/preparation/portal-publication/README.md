# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Strict Bayesian feedback advantage for the qutrit Werner–Holevo channel

## Original statement

    In the two-step quantum information-reclaiming model of Rexiti, Khabbazi Oskouei and Mancini, consider the qutrit Werner–Holevo channel
    $$
    \Phi(X)=\tfrac12\bigl(\operatorname{Tr}(X)I_3-X^{\mathsf T}\bigr),\qquad X\in M_3(\mathbb C).
    $$
    Call a finite family $K=(K_a)_{a=1}^{m_1}$ of complex $3\times3$ matrices a Kraus decomposition of $\Phi$ if
    $$
    \sum_{a=1}^{m_1}K_a X K_a^\dagger=\Phi(X)
    \quad\text{for every } X\in M_3(\mathbb C).
    $$
    Let $L=(L_b)_{b=1}^{m_2}$ be another Kraus decomposition of the same channel. Write $|A|=(A^\dagger A)^{1/2}$ for the positive semidefinite square root and $\|A\|_1=\operatorname{Tr}|A|$ for the trace norm. The two-step Markovian and Bayesian entanglement fidelities are
    $$
    F_{\mathrm M}(K,L)=\frac19\sum_{a=1}^{m_1}\sum_{b=1}^{m_2}
       \bigl(\operatorname{Re}\operatorname{Tr}(|L_b|\,|K_a|)\bigr)^2,
    $$
    $$
    F_{\mathrm B}(K,L)=\frac19\sum_{a=1}^{m_1}\sum_{b=1}^{m_2}
       \bigl\|L_b\,|K_a|\bigr\|_1^2.
    $$
    Does this channel supply a strict Bayesian advantage by satisfying both of the following assertions?
    
    - For every pair of finite Kraus decompositions $K,L$ of $\Phi$ (with arbitrary finite lengths $m_1,m_2$), $F_{\mathrm M}(K,L)\le \tfrac12$.
    - There exist two Kraus decompositions $K,L$ of $\Phi$, each of length three, such that $F_{\mathrm B}(K,L)>\tfrac12$.

## Source or original work

    Milajiguli Rexiti, Samad Khabbazi Oskouei, and Stefano Mancini, “On the effectiveness of Bayesian discrete feedback for quantum information reclaiming,” arXiv:2402.18941v1 (2024), Quantum Information Processing 23, 258 (2024), DOI 10.1007/s11128-024-04467-x. Section 5 (Conclusion), printed and PDF p. 12, first request in the final paragraph. “First, find other examples of channels for which Bayesian feedback is more effective than Marokovian one.” Section 2, pp. 2–3, Eqs. (1)–(9), specifies the Kraus representation and two-step feedback fidelities. The Werner–Holevo specialization gives a concrete candidate for this request.

## Definitions and assumptions

    The two channel uses act on $\mathbb C^3$. Both Kraus families represent the same linear channel on all complex matrices. Arbitrary complex Kraus operators, including zero operators, are allowed. The two environmental measurements may differ, with one fixed family for each step. In the Bayesian strategy the second correction depends on both measurement outcomes. The dagger denotes conjugate transpose, $\mathsf T$ denotes ordinary transpose, and $\operatorname{Tr}$ is the ordinary unnormalized trace. The trace of the product of the two positive semidefinite absolute values is real and nonnegative, so taking its real part agrees with Eq. (8).
