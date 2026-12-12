# Integer 3SUM on a deterministic word RAM

[Submission.lean](Submission.lean) exports the Lean theorem `Race.bound` for the exact time exponent
**1.920279408184742288404000000000000007**.

```
1920279408184742288404000000000000007/1000000000000000000000000000000000000
```

For every fixed natural κ, the solver decides whether three distinct positions sum to zero among n integers of magnitude at most n^κ. The target is the unchanged [benchmark statement](Submission/EndStatement.lean).

## Reproduction

Use Lean 4.33.1 and the pinned Lake manifest.

```sh
lake exe cache get
lake build +Submission:olean
lake env lean -DautoImplicit=false Submission.lean
```

## Contribution and attribution

This parameter refinement builds on [Max Petersen's proof](https://github.com/mvp593/math/tree/bca770d235e891cfa4f7e40911107f7daeb7d502) of the previous exponent. It uses Wang Jiong-han's weighted cache and [interval tools](https://github.com/Wang-jiong-han/3sum-weighted-cache/tree/e1ae71db2231f172c6541820e2ce0a54aa14fc64), the ternary construction of c0ldzy17 with floration's refinements, and earlier contributions from Joshua Wharton and Hrishik Sai Bojnal. Anthropic formalized the word-RAM benchmark based on work by Josh Alman and Virginia Vassilevska Williams. See [UPSTREAM.md](UPSTREAM.md) for the original README, credits, license and notices.

The new certificate uses digit probabilities p1 = 0.15865109445226839008 and p2 = 0.02929299777809443393, costs 0, 1.705524319087108937388754 and 3.413539902549447179746664, threshold 0.347639623319145154128394, and tilt 1.51660989653389764565. The Lean implementation scales the weights and threshold by 10^24, uses block lengths divisible by 600000000000000000000, and adjusts the enumeration, memory and runtime proofs. It derives the submitted exponent with strict slack above the internal exponent. The adaptation and local Lean checks were performed with OpenAI Codex using the supplied numerical certificate. CHANGES.txt lists changed and added Lean files relative to the pinned previous solver.
