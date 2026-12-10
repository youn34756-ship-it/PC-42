# Generalized complete observables in general relativity

**Jing-Hong Han — independent research project / working proof archive.**

Research developed with ChatGPT assistance. This directory preserves the foundational existence argument, the explicit countable construction, and subsequent exact examples as an independent project. The earlier PC-42 checked artifacts and the original research branch are unchanged.

## Main mathematical claim (analytic proof draft)

Let L be the smooth Lorentzian metrics of signature (-,+,+,+) on R^4, with its smooth compact-open Borel structure, and let E denote global isometry by arbitrary smooth diffeomorphisms. The proposed complete generalized observable is a Borel map O from L into a Polish space carrying a continuous action of the proper orthochronous Lorentz group G = SO^+(1,3), such that

$$g E g' \quad\Longleftrightarrow\quad \exists\lambda\in G:\; O(g')=\lambda\cdot O(g).$$

The construction also provides a positive existence answer for a particular separable C*-algebra unitary group and a negative result for locally compact abelian target groups. The generalized observable retains complete global isometry information but need not be a scalar invariant or an experimentally accessible observable. The target group's action is on the encoded data, not a global symmetry assumption on each input spacetime.

This addresses the generalized-observable existence questions in Problem 6 of Panagiotopoulos, Sparling and Christodoulou, *Incompleteness Theorems for Observables in General Relativity*, Phys. Rev. Lett. **131**, 171402 (2023), [DOI](https://doi.org/10.1103/PhysRevLett.131.171402), [arXiv:2305.04818](https://arxiv.org/abs/2305.04818). It is not a contradiction of their theorem excluding ordinary complete Borel invariants on rich families. It is not yet a classification of every possible target group or every underlying manifold topology.

## Research notes

| File | Content |
| --- | --- |
| [Problem6.md](Problem6.md) | Foundational analytic proof of the exact Borel complexity and generalized group-observable existence. Archived from the original research branch. |
| [Paper1_explicit_Borel_observable.md](Paper1_explicit_Borel_observable.md) | Universal explicit countable construction using proper metric structures, rooted fingerprints, compact patches, and a free-group orbit code. |
| [observable_eval/proof.md](observable_eval/proof.md) | Direct evaluation for global vacuum plane waves and a separate proposed continuity obstruction. |
| [lorentz_classification/proof.md](lorentz_classification/proof.md) | Direct classification on the decorated flat maximal globally hyperbolic development family. |
| [GR_observable_classification/proof.md](GR_observable_classification/proof.md) | General exact comparison rule; explicit classification for curvature-anchored Bianchi I cosmologies. |
| [ppwave_global_observables/proof.md](ppwave_global_observables/proof.md) | Direct evaluation for specified transversely inhomogeneous vacuum pp-wave families. |

The notes are archived in their original wording; historical remarks about repository state refer to the time each note was written.

## Reproducible exact checks

Python 3.13.5 and SymPy 1.14.0 were used to rerun all four scripts during archiving. Each script exited successfully and its stdout matched the corresponding saved results.txt byte-for-byte.

From this directory:

```sh
python -m pip install sympy==1.14.0
python observable_eval/evaluate.py
python lorentz_classification/classify.py
python GR_observable_classification/check.py
python ppwave_global_observables/check.py
```

The tests check exact algebraic identities and selected classifications; they are not substitutes for the general analytic proofs. The flat example script starts from developing-space configurations, while the direct curved-family examples use the specified analytic coordinate presentations.

## Research status and limits

- The general existence and countable construction are analytic proof drafts. They have not been independently peer reviewed or Lean certified.
- General countable mathematical construction and actual finite-time computation on an arbitrary smooth metric are different claims. The latter is not established here.
- Direct evaluation has been demonstrated only on the explicitly defined families in the notes.
- Literature priority, the full proof audit, and potential journal publication remain open. Nature is a prospective submission target, not a claim of acceptance or suitability already established.
- The original PC-42 official acceptance applies to the earlier registered richness results, not automatically to these new results.

The central objective of the independent manuscript is recovery of complete **generalized** Borel observables with a physically familiar target group, together with precise global classification constructions and direct evaluations.
