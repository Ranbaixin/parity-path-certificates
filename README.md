# Sharp certificates for path parity under mixed failures

How many original edges must one keep to preserve both parities of simple paths, even after faults? A single spanning subgraph must work for all endpoint pairs and all joint sets of at most **f** failed vertices and individually named edges.

For a graph on **r** vertices, write **μ** for a cap on edge multiplicities between distinct vertices. Loops have no cap. Among all finite undirected multigraphs with these parameters the largest minimum number of retained edge identities is

$$
\max_{2\le d\le\min(r,f+2)}
\min(\mu,f+3-d)\left(dr-\binom{d+1}{2}\right).
$$

An empty maximum is zero. With no multiplicity cap, replace the first factor by $f+3-d$. For example, at six vertices and two failures the three budgets are 14 for cap one, 24 for cap two and 27 without a cap. A graph having no nonloop edge needs zero retained edges.

## Compared results

- [ParityRaw.uniform_iff](ParityRaw.lean) gives the exact universal budget with a cap, including zero.
- [ParityRaw.uncapped_iff](ParityRaw.lean) gives the exact universal budget for arbitrary finite multiplicities.

The [independent statement](Challenge.lean) uses finite types specified by exhaustive lists, two endpoint functions and fault lists without repetitions. It quantifies over all inputs of the given order, including disconnected graphs. A surviving vertex has just the length-zero simple path to itself. Edges may be traversed in either direction. The retained edges are chosen before any faults or queries. The budget is tested on the original fault lists, even when a failed edge is absent from the certificate.

## Proof guide

The [article](Proof.md) states the two formulas in Theorem 1. Its construction time, component formulas, equality classification and counting statements lie outside the two comparison targets. In the main proof a join of a clique with an independent set supplies the lower bound. For the upper bound, the proof removes redundant copies, projects relations to two coordinates after each fault record, then counts the remaining identities by rank increments.

The original endpoints and identities are translated into a numbered model in [ParityRaw](ParityRaw.lean). See [the insertion step](ParityOddBlock.lean), [the deletion and counting argument](ParityGreedy.lean), [the treatment of loops](ParityLoopless.lean) and [the forcing examples](ParitySharp.lean). [Solution.lean](Solution.lean) imports the full proof tree. The [comparison config](comparator.json) fixes the two roots.

The matrix construction draws on [Kalai](https://doi.org/10.1007/BF02582930) and [Crespo Ruiz and Santos](https://escholarship.org/content/qt7n514431/qt7n514431_noSplash_b6eed3ec5708c28d18d4282289f8a9bb.pdf#page=3). For a related terminal problem counting retained vertices in digraphs after arc failures, see [Lochet et al.](https://doi.org/10.4230/LIPIcs.ITCS.2020.47). Further comparisons and precise references appear in the article. Priority is unconfirmed.

## Reproduction

Use the pinned [Lean 4.37.1 toolchain](lean-toolchain), including Lake, with Python 3.11 or newer. The [manifest](lake-manifest.json) has no external packages. Start in a clean checkout with the selected toolchain already installed.

```sh
python -I -B tools/rebuild.py
```

This checks the [file hashes](SHA256SUMS), builds the proof modules in order, builds the separate comparison specification, runs the default Lake build, and checks the axiom lists against [the recorded output](evidence/axioms.txt). The only two incomplete proofs are the required theorem stubs in the comparison specification. No proof module imports that file. The permitted dependencies are `propext`, `Quot.sound` and `Classical.choice`.

Separate local checks are recorded in [checks.json](evidence/checks.json). The [kernel replay](evidence/leanchecker.out), [type and dependency check](evidence/lakepure.out) and [verified con-ron comparison](evidence/compare-path-redacted.txt) succeeded. The comparison transcript replaces one local filesystem path with the exported filename. The hashes in the JSON refer to the original outputs. Machine-specific compiled files may vary. The rebuild command checks the Lean build and axiom reports only. It does not install or run the additional external checkers.

## Research assistance

OpenAI Codex (GPT-6) with native subagents performed the mathematical derivations, source search, Lean development, expository drafting and adversarial checks. No human verification of the mathematics, peer review or endorsement by the cited authors is claimed.
