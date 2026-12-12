# A deterministic word-RAM bound for integer 3SUM

The target is **O(n^1.92027940818474230)**. For each fixed natural number κ, the program handles every list of n integers with absolute values at most n^κ. It decides whether three distinct indices sum to zero. The proof uses the word-width and instruction costs specified in [EndStatement.lean](Submission/EndStatement.lean).

## Result

Lean 4.33.1 checked the full solver theorem Race.bound, the strict comparison, and the exact difference. See [verification.txt](verification.txt) for the local verification transcript.

[Audit.lean](Audit.lean) also derives a stronger result. For every rational exponent strictly above 1.920279408184742288404000000000000006 the solver satisfies the benchmark. The theorem ThreeSumAudit.tighter gives the explicit exponent **1.920279408184742288404000000000000007**. The proof uses a strict inequality and does not assert the endpoint.

The previous bound used for comparison is Max Petersen's exact exponent 1.920279408184742852448318176341826334. The supplied target lowers it by 5.52448318176341826334 × 10^−16. The stronger explicit bound lowers it by 5.64044318176341826327 × 10^−16. This is an asymptotic refinement of the same algorithm. It gives no estimate of a practical speedup or an input size at which one implementation would win. The result does not cover arbitrary real inputs.

## How to check

Use Lean 4.33.1 as pinned in lean-toolchain and the Lake manifest, with Mathlib at 0df444a360eaa60ab8c11dca51a86af692955474. Run from the extracted directory with the dependencies available.

```sh
lake exe cache get
lake build +Submission:olean
lake env lean -DautoImplicit=false -o .lake/build/lib/lean/Audit.olean Audit.lean
lake env leanchecker -v Audit
```

This is a large build. Set LEAN_NUM_THREADS=1 to reduce parallelism if memory is limited. The first two commands retrieve dependencies and build the solver. Audit imports it, checks the exact statement and comparison, and reports axioms. The last command replays the audit relative to its imports. The verification transcript describes the local build. The local check is separate from external leaderboard review.

## Proof guide

1. [Parameters.lean](Submission/Weighted/Parameters.lean) proves bounds on the entropy and the cache costs using rational interval estimates. The parameter values come from the six-term certificate in the supplied Python script. Lean does not execute or trust the Python code.
2. The probabilities for digits 1 and 2 are 0.15865109445226839008 and 0.02929299777809443393. The digit weights are 0, 1.705524319087108937388754 and 3.413539902549447179746664. The threshold per digit is 0.347639623319145154128394 and the exponential tilt is 1.51660989653389764565.
3. The cache uses integer weights and a cutoff scaled by 10^24. The Gibbs bases use the reciprocal scale in the exponential. The block length is 600000000000000000000 times a positive integer m so the type counts are integral. The modified solver carries these constants through the enumeration, branch tests, prefix headers, and memory bounds.
4. [GlobalParameters.lean](Submission/Weighted/GlobalParameters.lean) uses an intermediate bound of 1.920279408184742288404. The proof budgets the remaining slack for overheads in the actual deterministic program. [TernaryProfileRuntime.lean](Submission/Weighted/Global/TernaryProfileRuntime.lean) proves the eventual time inequality. [TernaryFinalSolver.lean](Submission/Weighted/Global/TernaryFinalSolver.lean) combines this with correctness and word-size bounds.
5. [Submission.lean](Submission.lean) exports Race.bound. [Audit.lean](Audit.lean) states the exact improvement over the previous exponent and computes the difference as a rational.

## Provenance

This is an adaptation of [Max Petersen's solver](https://github.com/mvp593/math/tree/bca770d235e891cfa4f7e40911107f7daeb7d502) with Wang Jiong-han's weighted cache. The interval and logarithm utilities are from [Wang's proof](https://github.com/Wang-jiong-han/3sum-weighted-cache/tree/e1ae71db2231f172c6541820e2ce0a54aa14fc64). The benchmark statement has SHA-256 4291e3f05781cea42f9d672ff73ceac1f6d1a0c3021038e94372fa8f7e1ad987. See the [previous verification receipt](https://bigospeedrun.com/receipts/direct-issue-326-48565892821-1) and [leaderboard](https://bigospeedrun.com/3sum).

[UPSTREAM.md](UPSTREAM.md) preserves the original README, author credits, notices and license. Its build results and inherited historical comments refer to earlier versions. CHANGES.txt lists all local Lean files added or changed relative to Petersen's solver. Changes include a smaller arithmetic proof in LightExtensionQuotientPredicate to reduce memory use. The benchmark and its machine semantics are unchanged.
