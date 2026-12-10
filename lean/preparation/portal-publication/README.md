# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Orthey et al.’s four-copy entanglement concentration conjecture for a single product success branch

## Original statement

    Does the upper bound in Eq. (8) hold for every direct universal conclusive protocol with a single product success branch, on every normalized pure two-qubit input?
    
    Write the input coefficients as $(c_1,c_2,c_3,c_4)=(C_{00},C_{01},C_{10},C_{11})$ in the computational basis. Denote the jointly successful output coefficients by $M(C)=K_A C^{\otimes 4}K_B^{\mathsf{T}}$, with the four Alice indices grouped into rows and the four Bob indices grouped into columns of $C^{\otimes 4}$. The success probability is
    
    $$p(C)=\sum_{i,j=0}^1 |M(C)_{ij}|^2.$$
    
    The conjectured inequality is
    
    $$
    p(C)\le 2|c_2^4c_3^4|+2|c_1^4c_4^4|
    -4\operatorname{Re}\!\bigl[c_1^2c_4^2\overline{c_2}^{\,2}\overline{c_3}^{\,2}\bigr].
    $$
    
    Section VIII asks for this bound for direct protocols using local operations and classical communication (LOCC) in general. Each pair of local contractions below gives such a protocol by local measurements and retaining the output when both parties succeed. A counterexample in this class therefore refutes the general conjecture.

## Source or original work

    Alexandre C. Orthey Jr., Aby Philip, Tulja Varun Kondra, and Alexander Streltsov, Optimality of universal conclusive entanglement concentration protocols, Phys. Rev. A 113, 062404 (2026), DOI 10.1103/bz3j-9njg. Fixed text arXiv:2509.09423v2 (3 June 2026). §VIII “Conclusion”, printed and PDF p. 6, right column, paragraph beginning “For future work, protocols that process four copies directly”.

## Definitions and assumptions

    The input is four identical copies of $|\psi_C\rangle=\sum_{i,j=0}^1 C_{ij}|ij\rangle$, with $C\in\mathbb{C}^{2\times 2}$ and $\sum_{i,j=0}^1|C_{ij}|^2=1$. The input family includes product states.
    
    Fix $K_A,K_B\in\mathbb{C}^{2\times 16}$ once for all inputs. Each acts on the four qubits held by its party, with a single qubit as output, and satisfies $I_{16}-K_X^\dagger K_X\succeq 0$ for $X\in\{A,B\}$. The direct protocol applies these maps to the four input copies without an intermediate Schmidt-state conversion.
    
    Universality requires $M(C)_{01}=M(C)_{10}=0$ and $M(C)_{00}=M(C)_{11}$ for every normalized $C$. This makes the output vector a scalar multiple, possibly zero, of $|\phi^+\rangle=(|00\rangle+|11\rangle)/\sqrt{2}$.
