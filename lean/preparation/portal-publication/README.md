# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Perfect adaptive fusion for graph codes with connected progenitor graphs

## Original statement

    Let $G=(V,E)$ be a finite connected simple graph with a distinguished encoding vertex $e$ incident to at least one edge. Regard $G$ as the progenitor graph of a graph code whose physical qubits are indexed by $V\setminus\{e\}$ and which encodes one logical qubit. Prove that this code admits a perfect adaptive fusion strategy. Such a strategy fixes an order of the physical vertices and chooses a Pauli failure axis $X$, $Y$, or $Z$ at each vertex using only the success or failure outcomes of earlier attempts. It must give a successful logical fusion for every outcome in which at least one physical fusion succeeds.

## Source or original work

    Kenneth Goodenough, Andrew Landahl, Joon Lee, Antonio Russo, and Kevin Thompson, Optimal Fusion Strategies for Quantum Computation, arXiv:2609.02559v2 (2026). §6, Discussion, paragraph beginning “Early on in this project”, p. 10.

## Definitions and assumptions

    Work in the noiseless, lossless model. A failed physical fusion measures both corresponding qubits in the chosen Pauli basis. Write $I$ for the identity and ignore Pauli phases. For each $u\in V$, the canonical graph-state stabilizer generator is $\Gamma_u=X_u\prod_{w\in N_G(u)}Z_w$. A nontrivial logical operator is the restriction to $V\setminus\{e\}$ of a product $\Gamma_U=\prod_{u\in U}\Gamma_u$, with $U\subseteq V$ and a nonidentity letter at $e$.
    
    For a given outcome, Proposition 3.1 says that logical failure occurs exactly when some nontrivial logical operator is a substring of the realized failure-axis string. Equivalently, its letter at each failed vertex is $I$ or that vertex's chosen axis, and its letter at each successful vertex is $I$.
