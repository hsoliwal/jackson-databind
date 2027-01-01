# Start here: M3 and MOP in one page (owner, 2026-12-20)
<!-- MOP-SIMPLE-CORE-PREAMBLE-2026-12-20-1 -->
<!-- MOP-ONE-SCOPE-PER-LLM-PASS-2026-12-20-1 -->
<!-- MOP-STUB-LOG-FILL-2026-12-20-1 -->
<!-- MOP-LOCAL-CHROME-LLM-2026-12-20-1 -->
<!-- MOP-EASE-RECORD-2026-12-20-1 -->

Everything else in this file is detail. **LDD (SYNEXIA-LDD-PROGRESSIVE-SCAFFOLDING-1):** Start from a chat prompt or TODO as a candidate, not an approved contract. Seal the public contract and scope, scaffold top-down (repository → project → module → package → file → class → method; inventory imports and caller/callee edges), and log each down/up review handoff and bounded observed behavior. Atomize and patternize only when behavior, effects and public interfaces are preserved. Fold code and docs upward after independent diff, lint, compile, tests and runtime checks; missing evidence stays NOT_RUN. Keep raw logs and exact source pins; MOP/M3 and CPULLM summaries are navigation only. No stub, summary, unchecked dependency or model output can approve promotion. This applies to repository, nested project and agent guidance without overriding stricter rules. The work itself is one loop:

1. **Pick one unit:** a file, package, module, project or recipe, at a pinned revision. One LLM
   pass works on one unit and never edits a file outside it.
2. **Pack it:** the unit's bytes and hashes, its parent's public contract, the rules that apply,
   the gates, and earlier evidence for the same input.
3. **Run one pass:** an existing recipe first, the local Chrome model next, a larger model only for
   what is left. A model answer is only a candidate; the gates decide. New code/refactoring/bugs:
   recipe-scaffold missing call-logging stubs or test-only debug probes: WHAT, HOW, WHY, IN, OUT,
   EFFECTS, COST and EXAMPLES. Driver runs them; reproduce red, drill down to first divergence;
   fill/fix one method or file from logs through a recipe. Unresolved stubs HOLD, never fake success.
4. **Gate it:** a gate that did not run, for any reason (not configured, skipped, no runner), has
   the result NOT_RUN: never FAIL, never PASS. Other results are PASS or FAIL. Run diff, lint,
   compile, tests, runtime, in that order, never failing fast (Maven `-fae`).
5. **Record it:** if this input and pass were already recorded, reuse that result instead of
   rerunning; otherwise keep the new one. Summarize a log cheapest first: compiler codes first,
   then CAESAR goal classes, regex rules, Luhn ranking, and a model last.
6. **Widen** to the parent unit only when every child passed.

Recipes do two things to the code they read: they atomize it and patternize it. The same hand edit
in more than two units becomes a recipe. A recipe bug is fixed in the recipe, with a JUnit that
fails before the fix and passes after; the fixed recipe then runs on every copy of the bug, and a
second run on its own output changes nothing.
Agents: one session commits; each helper prepares one unit's candidate and never commits. Model
sessions and worker threads come from the measured CPU, RAM, GPU and VRAM, never a fixed number.
Kept easy on purpose: each way M3 was made easy for LLMs is recorded with its reason. Add to it;
never remove without the owner's dated decision. This page stays first and under 40 lines.

Full rules: owner invariants SYNEXIA-MOP-SIMPLE-CORE-1, SYNEXIA-MOP-ONE-SCOPE-PER-LLM-PASS-1,
SYNEXIA-MOP-STUB-LOG-FILL-1 and SYNEXIA-MOP-LOCAL-CHROME-LLM-1, kept with `tools/mop/mop.py` in the
owner's private Synexia workspace. This repository's own rules, licences and history stay in force;
never rebase or force-push the default branch; licensing is the owner's call. Policy record only:
not evidence that any code here has been processed or verified.

## Fix bugs from the log (owner, 2026-12-25)
<!-- MOP-LOG-FIRST-FIX-2026-12-25-1 -->
Bugs are fixed with the same drill-down logging that scaffolds new code. Reproduce the failure
(red) on the pinned revision in a scratch copy. Add test-only debug probes, log lines at the failing
unit's boundaries: entry, exit, each branch, each input and output, each dependency call. Rerun
only the failing case and summarize its log cheapest first. Fix at the first divergence, the first
logged line that breaks the contract: in the owning recipe or unit, entering the source only
through a recipe, with a test that fails before the fix and passes after. Keep the log and its
summary as evidence; remove the debug-only lines before review. A log line never changes behavior.
Unresolved stubs HOLD, never fake success. Full rule: owner invariant SYNEXIA-LDD-1,
sections 11 and 12, kept with the invariants above.

# Repository agent instructions


## Superset merge and history-audit rule (2026-11-18)

Read [.github/MERGE_RULE.md](.github/MERGE_RULE.md) before changing an existing implementation or integrating any branch or PR.
Preserve the supported additive API/behavior superset and select implementations by correctness, predictability, measured performance, then elegance.
Audit all reachable history back to every root, all branches/tags and all PR states for lost code or regressions; preserve append-only history.
Record actual UTC coverage and remaining work in [.github/HISTORY_AUDIT.tsv](.github/HISTORY_AUDIT.tsv); policy installation is not a completed source-history audit.
Prefer verified Apache-2.0 sources and independent implementations while preserving all existing third-party rights; LLM rewriting does not remove license obligations.
Detailed private recipe/proof records remain in canonical Synexia; the compact local policy and checkpoint make the rule discoverable here.
<!-- MERGE-SUPERSET-HISTORY-20261118-2 -->

<!-- m3scale-mop-lock:begin -->
## M3Scale protocol for Machine-Oriented Programming

M3Scale is the scaffolding protocol for Machine-Oriented Programming. FLLDCIM is how the machine moves through it. Apply this protocol to source transformations in this repository.

1. Inventory the project, module, package, file and code element. Identify the observable contract before editing. Extract cohesive private atoms where the caller can compose them while preserving results, effects, evaluation order, exceptions and resource ownership.
2. Prepare independent files in parallel from a sealed baseline. Apply passes serially within each file. Give each pass a bound and record its fixed point, refusal or remaining obligation.
3. Resolve dependencies and affected consumers, including same-package calls and relevant runtime bindings. Use normalized logic hashes, structural hashes and SimHash to nominate reuse. Record pattern roles and the evidence for substitution.
4. Before accepting the combined edits, check each consumer assumption against its provider’s declared guarantees. Bind the combined verification result to the exact source revisions and dependency context. Hold changes with stale or incomplete evidence. Use the repository’s existing review and verification gates for publication.

Policy ID `SYNEXIA-MOP-SDK-CORE-INVARIANTS-1`. Canonical clause SHA-256 `9e649643fd9672b47f0536c4df4394f7bf4b25cce39c4513ae2f439527e80a73` at Synexia revision `43223a4d8673a6c9325de94c28685ee19d27f562`. This local instruction records adoption. Verification of a particular transformation requires its own evidence.
<!-- m3scale-mop-lock:end -->

## Priority 0 — M3Scale / Machine-Oriented Programming code-entry invariant (owner-locked 2026-12-06)

Every change that enters this repository follows owner invariant **SYNEXIA-OWNER-LOCK-M3SCALE-MOP-1**, kept in the private Synexia convergence workspace. M3Scale is the scaffolding protocol for Machine-Oriented Programming, and FLLDCIM is how the machine moves through it.

- **Downward:** project → module → package → file → code element. Extract cohesive behavior into private atoms so each upstream method reads as a composition of private and public atoms, and keep its contract unchanged. Cohesion matters more than line count.
- **Across:** independent files may be transformed in parallel. The unit of independence is the **sealed contract**: API/ABI, behavior, exceptions, state, ordering, concurrency, serialization and resources. A change that crosses it is widened to the parent and verified there.
- **Upward:** rebuild dependencies from imports, then resolved symbols, then runtime evidence. Exact, normalized-logic, structural and SimHash fingerprints nominate reuse candidates. They never prove equivalence.
- **Code becomes protocol:** an admitted atom states what it requires, guarantees and can affect, and what evidence makes substitution safe. Unrecognized structure is recorded as typed residue, never guessed.
- **Parallel candidates, serial truth:** workers produce candidates and proofs. Only verified changes advance shared state, through serial admission and merge commits. No model or agent certifies its own output.
- **Verification order:** diff → linter → compile → tests → runtime. Results are recorded literally as PASS, FAIL, HOLD or NOT_RUN.
- **History decides:** inventory history and every PR state before changing an owner, preserve the additive superset, and restore lost code from exact history.

Existing license, provenance, custody and repository-specific rules stay in force. This pointer is a policy record, not evidence that any code has already been transformed or verified.

<!-- BEGIN SYNEXIA-LDD-INVARIANT-1 -->
## Owner invariant — LDD: Log-Driven Scaffolding Development (2026-12-24)

LDD is mandatory for new development, repair, atomization and patternization, in addition to existing M3/MOP, recipe-first, consolidation-first and acceptance rules. It applies to human and agent work. A chat prompt, TODO, issue or accepted FAQ is a work input, not evidence of an implemented contract.

1. **Establish the truth first.** Pin the source revision, prompt/TODO identity, scope, existing tests, contracts, callers/callees and known gaps. Document the business intent, interface, inputs/outputs, exceptions, effects, state/lifetime, cost and examples; mark unknowns, conflicts and assumptions explicitly. No invented behavior or automatic promotion of model output.
2. **Drill down progressively:** repository → project → module → package → file → class → function/method → imports, dependencies and atoms. Record each scope's owner, parent, requirements and source evidence. Resolve imports, symbol bindings, call boundaries and dependencies with the compiler/AST/LST, not text guesses. Scaffold from the top down in an isolated candidate/fixture; each unresolved body remains a conspicuous failing stub, never a fake successful production implementation.
3. **Log at each boundary, down and up.** All new scaffolds and changed method boundaries require structured entry/exit/failure evidence with stable scope/call/parent IDs, source revision, phase and outcome. Use the project's logging/tracing facility, bounded diagnostics and redaction; never log raw secrets, personal data or arbitrary argument/result payloads. Instrumentation must preserve semantics, performance budgets, exceptions, ordering and lifetime; no logging-induced behavior changes. Logs establish observed facts only; missing observations are UNKNOWN, not proof of correctness or absence.
4. **Make each unit self-sufficient within its contract:** document caller/callee obligations, inputs, outputs, pre/postconditions, effects, errors, dependency ownership, concurrency and examples; atomize cohesive internal logic and patternize repeated structures through qualified, reusable recipes. Preserve external signatures, public contract and behavior unless separately approved. Tests for reusable recipes and retained counterexamples are mandatory; no unresolved stubs in delivered production paths.
5. **Drill up and reconcile:** atom/method → class/file → package → module → project → repository (and consuming repositories). Keep linked documentation synchronized in both directions. Verify caller/callee and dependency closure and run diff, lint, compile, regression tests and runtime gates as applicable. Record PASS/FAIL/NOT_RUN independently; do not report an unrun gate as pass. No widening or promotion while a required child gate fails or is unrun; retain all failures and residuals.
6. **CPU-first evidence and refinement:** use the existing MOP/M3 orchestration, build-log signals and CPULLM extractive/hierarchical/Luhn summarizers where available, pinned to input/tool revisions. Keep byte/hash-indexed sources, diagnostics, coverage/residuals and append-only receipts. Summary and LLM results are candidates, never acceptance evidence on their own. Reuse exact-input receipts, refine recipes/tools from verified failures, and require deterministic replay/idempotence where applicable.
7. **Delivery:** keep scoped, additive changes and preserve existing instruction files and contracts. No force-push, rebase or squash of protected append-only development history. Reconcile with the canonical owner before publishing reusable recipes/tools; product repositories receive qualified outputs, not unverified donor code. If shared tools or gates are unavailable, record the limitation and keep work unqualified.

This invariant governs implementation and documentation; it does not supersede stricter safety, privacy, licensing, repository-specific constraints or required approval gates.
**LDD debugging and regression loop (2026-12-25).** Apply the same FLLDCIM/MOP/M3 traversal to bugs, enhancements, documentation, proposals, SDK glue and the development tools themselves. Begin with a pinned reproducible observation or a typed unresolved requirement. Record the expected outcome, actual outcome and failure fingerprint. Use the existing logger, debugger, test harness or build-log owner to place bounded, redacted diagnostic probes at the project, module, file, method and relevant atom boundaries. Follow actual callers, callees and dependencies and refine the smallest scope that distinguishes the same failure from success. Keep working behavior intact; stubs are only for missing behavior or isolated test doubles, and a reached unfinished stub fails explicitly. Retain the original failure and trace, compare the recipe-emitted candidate against the same stimulus and acceptance oracle, then re-run affected behavior, caller closure and parent gates bottom-up. Use existing MOP/M3 deterministic tools and extractive or hierarchical CPULLM summaries before sending typed residuals to a model. Debug text, assertions and summaries are observations, not independent verification. Preserve append-only receipts and counterexamples, record unobserved paths and unrun gates, and deposit authorized evidence in canonical Synexia, GitHub and Drive. Every nested agent instruction inherits this rule; repository-local stricter rules still apply.

**FAQ-Driven Development (M3-FAQDD).** Carry each work question as a stable, source-bound FAQ requirement with its answer or explicit unknown, observable acceptance and counterexamples, owning scope, dependencies, current test and evidence references. Reconcile the FAQ and documentation with execution facts from the same LDD traversal. Independent acceptance evidence is required at every affected boundary.

<!-- END SYNEXIA-LDD-INVARIANT-1 -->


<!-- M3-DCD-LDD-1:2026-12-26 -->
## M3-DCD-LDD-1 — mandatory donor-first / debug-log development across modules
For bugs, docs, proposals, enhancements, refactors, tests and process changes, pin donor implementation/license/API/fixture before coding, then reuse > compose > bridge > adapt > fork > new code for typed residual only. M3/MOP FAQDD LDD CPU-first parser/index/dedup and Luhn/Sumy, bounded untrusted CpuLLM residue. Drill project>module>package>class>method>import/caller/callee, scaffold typed WHAT/HOW/WHY/IN/OUT/EFFECTS/COST/EXAMPLES stubs and controlled structured debug logs (correlation/span/hash/redacted shape/branch/outcome/elapsed); compare good/bad traces for earliest contract divergence. Independent bottom-up diff/lint/compile/tests/runtime/license/privacy gates, NOT_RUN!=PASS; logs are not proof. Preserve upstream and nested stricter invariants, Maven-first and OpenAPI for established HTTP, refine recipes and deposit permitted evidence to GitHub/Drive without archives.
<!-- /M3-DCD-LDD-1:2026-12-26 -->

<!-- SYNEXIA-LDD-2026-12-24:BEGIN -->
## Mandatory LDD — Log-Driven Scaffolding Development

Applies to every task, repository, project and agent, including a natural-language chat prompt or TODO. Reconcile existing work and pin the contract, source, task and applicable rules first. LDD extends the existing M3/MOP stub-log-fill invariant (SYNEXIA-MOP-STUB-LOG-FILL-1); it does not replace existing laws.

- **Drill down:** repository → project → module → package → file → class → function/method → resolved imports, symbols and caller/callee contracts. Scaffold progressively and add structured entry/exit/error/effect evidence and documentation at each level, without changing existing signatures or behavior. Atomize and patternize through tested recipes. A new unimplemented stub must fail explicitly; never return fabricated success.
- **Drill up:** verify the leaf and its real callers/callees, then reconcile file → package → module → project → repository and cross-repository consumers. Update documentation and traceable summaries at every boundary. Never widen or promote over failed, missing, stale or untested required evidence.
- Each method packet is self-sufficient: identity, WHAT/HOW/WHY/IN/OUT/EFFECTS/COST/EXAMPLES, contract, resolved dependencies, caller assumptions, behavioral evidence, gate requirements and unknowns; one bounded unit per pass. Reuse MOP/M3 CPU-first tools (BLLSE, CAESAR, lexical/AST signals, regex and CPULLM/Luhn summarizers); local model for typed residue only.
- Logs are observations, not proof. Preserve original evidence and source hashes; use digests/redaction, bounded capture and test-only scaffolding; never ship instrumentation or stubs in product postimages. Model outputs remain candidates; promote through tested recipe fixed point and independent diff → lint → compile → tests → runtime gates, with NOT_RUN distinct from PASS and FAIL.
- Retain append-only source-pinned receipts, counterexamples and reviewed improvements to the process. Preserve repository-specific rules, licensing, ownership, single-writer leases, NRD and product/convergence boundaries. No history rewrite. Policy presence does not certify execution.

Canonical owner: Synexia, SYNEXIA-MOP-STUB-LOG-FILL-1, LDD extension dated 2026-12-24. This portable rule is binding even when private canonical files are inaccessible.
<!-- SYNEXIA-LDD-2026-12-24:END -->


# Start here: M3 and MOP in one page (owner, 2026-12-20)
<!-- MOP-SIMPLE-CORE-PREAMBLE-2026-12-20-1 -->
<!-- MOP-ONE-SCOPE-PER-LLM-PASS-2026-12-20-1 -->
<!-- MOP-STUB-LOG-FILL-2026-12-20-1 -->
<!-- MOP-LOCAL-CHROME-LLM-2026-12-20-1 -->
<!-- MOP-EASE-RECORD-2026-12-20-1 -->

Everything else in this file is detail. The work itself is one loop:

1. **Pick one unit:** a file, package, module, project or recipe, at a pinned revision. One LLM
   pass works on one unit and never edits a file outside it.
2. **Pack it:** the unit's bytes and hashes, its parent's public contract, the rules that apply,
   the gates, and earlier evidence for the same input.
3. **Run one pass:** an existing recipe first, the local Chrome model next, a larger model only for
   what is left. A model answer is only a candidate; the gates decide. New code and refactoring: a
   recipe scaffolds stubs that log every call and state WHAT the method does, HOW, WHY, IN, OUT,
   EFFECTS, COST and EXAMPLES; a driver runs them; each body is synthesized from that description
   and its logged examples, one method per pass, and enters the source only through a recipe.
4. **Gate it:** a gate that did not run, for any reason (not configured, skipped, no runner), has
   the result NOT_RUN: never FAIL, never PASS. Other results are PASS or FAIL. Run diff, lint,
   compile, tests, runtime, in that order, never failing fast (Maven `-fae`).
5. **Record it:** if this input and pass were already recorded, reuse that result instead of
   rerunning; otherwise keep the new one. Summarize a log cheapest first: compiler codes first,
   then CAESAR goal classes, regex rules, Luhn ranking, and a model last.
6. **Widen** to the parent unit only when every child passed.

Recipes do two things to the code they read: they atomize it and patternize it. The same hand edit
in more than two units becomes a recipe. A recipe bug is fixed in the recipe, with a JUnit that
fails before the fix and passes after; the fixed recipe then runs on every copy of the bug, and a
second run on its own output changes nothing.
Agents: one session commits; each helper prepares one unit's candidate and never commits. Model
sessions and worker threads come from the measured CPU, RAM, GPU and VRAM, never a fixed number.
Kept easy on purpose: each way M3 was made easy for LLMs is recorded with its reason. Add to it;
never remove without the owner's dated decision. This page stays first and under 40 lines.

Full rules: owner invariants SYNEXIA-MOP-SIMPLE-CORE-1, SYNEXIA-MOP-ONE-SCOPE-PER-LLM-PASS-1,
SYNEXIA-MOP-STUB-LOG-FILL-1 and SYNEXIA-MOP-LOCAL-CHROME-LLM-1, kept with `tools/mop/mop.py` in the
owner's private Synexia workspace. This repository's own rules, licences and history stay in force;
never rebase or force-push the default branch; licensing is the owner's call. Policy record only:
not evidence that any code here has been processed or verified.

## Fix bugs from the log (owner, 2026-12-25)
<!-- MOP-LOG-FIRST-FIX-2026-12-25-1 -->
Bugs are fixed with the same drill-down logging that scaffolds new code. Reproduce the failure
(red) on the pinned revision in a scratch copy. Add test-only debug probes, log lines at the failing
unit's boundaries: entry, exit, each branch, each input and output, each dependency call. Rerun
only the failing case and summarize its log cheapest first. Fix at the first divergence, the first
logged line that breaks the contract: in the owning recipe or unit, entering the source only
through a recipe, with a test that fails before the fix and passes after. Keep the log and its
summary as evidence; remove the debug-only lines before review. A log line never changes behavior.
Unresolved stubs HOLD, never fake success. Full rule: owner invariant SYNEXIA-LDD-1,
sections 11 and 12, kept with the invariants above.

# Repository agent instructions


## Superset merge and history-audit rule (2026-11-18)

Read [.github/MERGE_RULE.md](.github/MERGE_RULE.md) before changing an existing implementation or integrating any branch or PR.
Preserve the supported additive API/behavior superset and select implementations by correctness, predictability, measured performance, then elegance.
Audit all reachable history back to every root, all branches/tags and all PR states for lost code or regressions; preserve append-only history.
Record actual UTC coverage and remaining work in [.github/HISTORY_AUDIT.tsv](.github/HISTORY_AUDIT.tsv); policy installation is not a completed source-history audit.
Prefer verified Apache-2.0 sources and independent implementations while preserving all existing third-party rights; LLM rewriting does not remove license obligations.
Detailed private recipe/proof records remain in canonical Synexia; the compact local policy and checkpoint make the rule discoverable here.
<!-- MERGE-SUPERSET-HISTORY-20261118-2 -->

<!-- m3scale-mop-lock:begin -->
## M3Scale protocol for Machine-Oriented Programming

M3Scale is the scaffolding protocol for Machine-Oriented Programming. FLLDCIM is how the machine moves through it. Apply this protocol to source transformations in this repository.

1. Inventory the project, module, package, file and code element. Identify the observable contract before editing. Extract cohesive private atoms where the caller can compose them while preserving results, effects, evaluation order, exceptions and resource ownership.
2. Prepare independent files in parallel from a sealed baseline. Apply passes serially within each file. Give each pass a bound and record its fixed point, refusal or remaining obligation.
3. Resolve dependencies and affected consumers, including same-package calls and relevant runtime bindings. Use normalized logic hashes, structural hashes and SimHash to nominate reuse. Record pattern roles and the evidence for substitution.
4. Before accepting the combined edits, check each consumer assumption against its provider’s declared guarantees. Bind the combined verification result to the exact source revisions and dependency context. Hold changes with stale or incomplete evidence. Use the repository’s existing review and verification gates for publication.

Policy ID `SYNEXIA-MOP-SDK-CORE-INVARIANTS-1`. Canonical clause SHA-256 `9e649643fd9672b47f0536c4df4394f7bf4b25cce39c4513ae2f439527e80a73` at Synexia revision `43223a4d8673a6c9325de94c28685ee19d27f562`. This local instruction records adoption. Verification of a particular transformation requires its own evidence.
<!-- m3scale-mop-lock:end -->

## Priority 0 — M3Scale / Machine-Oriented Programming code-entry invariant (owner-locked 2026-12-06)

Every change that enters this repository follows owner invariant **SYNEXIA-OWNER-LOCK-M3SCALE-MOP-1**, kept in the private Synexia convergence workspace. M3Scale is the scaffolding protocol for Machine-Oriented Programming, and FLLDCIM is how the machine moves through it.

- **Downward:** project → module → package → file → code element. Extract cohesive behavior into private atoms so each upstream method reads as a composition of private and public atoms, and keep its contract unchanged. Cohesion matters more than line count.
- **Across:** independent files may be transformed in parallel. The unit of independence is the **sealed contract**: API/ABI, behavior, exceptions, state, ordering, concurrency, serialization and resources. A change that crosses it is widened to the parent and verified there.
- **Upward:** rebuild dependencies from imports, then resolved symbols, then runtime evidence. Exact, normalized-logic, structural and SimHash fingerprints nominate reuse candidates. They never prove equivalence.
- **Code becomes protocol:** an admitted atom states what it requires, guarantees and can affect, and what evidence makes substitution safe. Unrecognized structure is recorded as typed residue, never guessed.
- **Parallel candidates, serial truth:** workers produce candidates and proofs. Only verified changes advance shared state, through serial admission and merge commits. No model or agent certifies its own output.
- **Verification order:** diff → linter → compile → tests → runtime. Results are recorded literally as PASS, FAIL, HOLD or NOT_RUN.
- **History decides:** inventory history and every PR state before changing an owner, preserve the additive superset, and restore lost code from exact history.

Existing license, provenance, custody and repository-specific rules stay in force. This pointer is a policy record, not evidence that any code has already been transformed or verified.

<!-- BEGIN SYNEXIA-LDD-INVARIANT-1 -->
## Owner invariant — LDD: Log-Driven Scaffolding Development (2026-12-24)

LDD is mandatory for new development, repair, atomization and patternization, in addition to existing M3/MOP, recipe-first, consolidation-first and acceptance rules. It applies to human and agent work. A chat prompt, TODO, issue or accepted FAQ is a work input, not evidence of an implemented contract.

1. **Establish the truth first.** Pin the source revision, prompt/TODO identity, scope, existing tests, contracts, callers/callees and known gaps. Document the business intent, interface, inputs/outputs, exceptions, effects, state/lifetime, cost and examples; mark unknowns, conflicts and assumptions explicitly. No invented behavior or automatic promotion of model output.
2. **Drill down progressively:** repository → project → module → package → file → class → function/method → imports, dependencies and atoms. Record each scope's owner, parent, requirements and source evidence. Resolve imports, symbol bindings, call boundaries and dependencies with the compiler/AST/LST, not text guesses. Scaffold from the top down in an isolated candidate/fixture; each unresolved body remains a conspicuous failing stub, never a fake successful production implementation.
3. **Log at each boundary, down and up.** All new scaffolds and changed method boundaries require structured entry/exit/failure evidence with stable scope/call/parent IDs, source revision, phase and outcome. Use the project's logging/tracing facility, bounded diagnostics and redaction; never log raw secrets, personal data or arbitrary argument/result payloads. Instrumentation must preserve semantics, performance budgets, exceptions, ordering and lifetime; no logging-induced behavior changes. Logs establish observed facts only; missing observations are UNKNOWN, not proof of correctness or absence.
4. **Make each unit self-sufficient within its contract:** document caller/callee obligations, inputs, outputs, pre/postconditions, effects, errors, dependency ownership, concurrency and examples; atomize cohesive internal logic and patternize repeated structures through qualified, reusable recipes. Preserve external signatures, public contract and behavior unless separately approved. Tests for reusable recipes and retained counterexamples are mandatory; no unresolved stubs in delivered production paths.
5. **Drill up and reconcile:** atom/method → class/file → package → module → project → repository (and consuming repositories). Keep linked documentation synchronized in both directions. Verify caller/callee and dependency closure and run diff, lint, compile, regression tests and runtime gates as applicable. Record PASS/FAIL/NOT_RUN independently; do not report an unrun gate as pass. No widening or promotion while a required child gate fails or is unrun; retain all failures and residuals.
6. **CPU-first evidence and refinement:** use the existing MOP/M3 orchestration, build-log signals and CPULLM extractive/hierarchical/Luhn summarizers where available, pinned to input/tool revisions. Keep byte/hash-indexed sources, diagnostics, coverage/residuals and append-only receipts. Summary and LLM results are candidates, never acceptance evidence on their own. Reuse exact-input receipts, refine recipes/tools from verified failures, and require deterministic replay/idempotence where applicable.
7. **Delivery:** keep scoped, additive changes and preserve existing instruction files and contracts. No force-push, rebase or squash of protected append-only development history. Reconcile with the canonical owner before publishing reusable recipes/tools; product repositories receive qualified outputs, not unverified donor code. If shared tools or gates are unavailable, record the limitation and keep work unqualified.

This invariant governs implementation and documentation; it does not supersede stricter safety, privacy, licensing, repository-specific constraints or required approval gates.
<!-- END SYNEXIA-LDD-INVARIANT-1 -->


<!-- M3-DCD-LDD-1:2026-12-26 -->
## M3-DCD-LDD-1 — mandatory donor-first / debug-log development across modules
For bugs, docs, proposals, enhancements, refactors, tests and process changes, pin donor implementation/license/API/fixture before coding, then reuse > compose > bridge > adapt > fork > new code for typed residual only. M3/MOP FAQDD LDD CPU-first parser/index/dedup and Luhn/Sumy, bounded untrusted CpuLLM residue. Drill project>module>package>class>method>import/caller/callee, scaffold typed WHAT/HOW/WHY/IN/OUT/EFFECTS/COST/EXAMPLES stubs and controlled structured debug logs (correlation/span/hash/redacted shape/branch/outcome/elapsed); compare good/bad traces for earliest contract divergence. Independent bottom-up diff/lint/compile/tests/runtime/license/privacy gates, NOT_RUN!=PASS; logs are not proof. Preserve upstream and nested stricter invariants, Maven-first and OpenAPI for established HTTP, refine recipes and deposit permitted evidence to GitHub/Drive without archives.
<!-- /M3-DCD-LDD-1:2026-12-26 -->


# AGENTS.md

This file provides guidance to AI coding agents (Claude Code, Codex, Copilot and others) when working with code in this repository.

## Behavioral

1. Don’t assume. Don’t hide confusion. Surface tradeoffs.
2. Minimum code that solves the problem. Limit speculative additions.
3. Touch only what you must, clean up only your own mess -- but do suggest additional related fixes.
4. Define success criteria. Loop until verified.

## Project Overview

This is **jackson-databind**, the general-purpose data-binding functionality and tree-model for Jackson Data Processor. It builds on the Streaming API (jackson-core) and uses jackson-annotations for configuration. This file covers the Jackson 3 branches (`3.1` through `3.x`), which require JDK 17+ and use the `tools.jackson` package namespace (2.x used `com.fasterxml.jackson`).

**Key characteristics:**
- Comprehensive test coverage
- Thread-safe mapper instances (as of Jackson 3.0)
- Maven-based build system with Maven wrapper (`./mvnw`)
- Supports multiple JDK versions (17, 21, 25) with special test profiles

## Common Development Commands

### Building and Testing

```bash
# Full build with tests
./mvnw clean verify

# Build without tests (faster)
./mvnw clean install -DskipTests

# Run tests only
./mvnw test

# Run a specific test class
./mvnw test -Dtest=ClassName

# Run a specific test method
./mvnw test -Dtest=ClassName#methodName

# Generate test report
./create-test-report.sh  # runs: mvn surefire-report:report

# Verify Android SDK compatibility
./mvnw animal-sniffer:check

# JDK 21+ test sources: the `java21` profile auto-activates on JDK 21+,
# so no flag is normally needed (`-Pjava21` just forces it on)
```

### Code Quality

```bash
# Run with ErrorProne static analysis
./mvnw verify -Perrorprone

# Generate code coverage report
./mvnw test jacoco:report
# Report will be in target/site/jacoco/

# Check dependencies
./mvnw dependency:tree
```

## Code Architecture

### Core Components Hierarchy

1. **ObjectMapper** (`ObjectMapper.java`): The main entry point for all Jackson databind operations
   - Thread-safe and fully immutable (as of 3.0)
   - Uses builder pattern for construction (`JsonMapper.builder()` for JSON)
   - Contains caches for serializers/deserializers

2. **Serialization Path** (`ser/` package):
   - `SerializerFactory` / `BeanSerializerFactory`: Creates serializers
   - `ValueSerializer`: Base class for all serializers
   - `BeanSerializer`: Handles POJO serialization
   - `BeanPropertyWriter`: Writes individual bean properties
   - `SerializationContext`: Context for serialization process

3. **Deserialization Path** (`deser/` package):
   - `DeserializerFactory` / `BeanDeserializerFactory`: Creates deserializers
   - `ValueDeserializer`: Base class for all deserializers
   - `BeanDeserializer` (in `deser/bean/`) / `BeanDeserializerBuilder`: Handles POJO deserialization
   - `SettableBeanProperty`: Represents a settable bean property
   - `DeserializationContext`: Context for deserialization process

4. **Type System** (`type/` package):
   - `JavaType` (in root `databind` package): Represents Java types with full generic information
   - `TypeFactory`: Creates JavaType instances
   - Critical for handling generics correctly

5. **Introspection** (`introspect/` package):
   - `AnnotatedClass`, `AnnotatedMethod`, `AnnotatedField`: Represents annotated members
   - `AnnotationIntrospector` (in root `databind` package): Processes annotations to configure behavior
   - Handles reflection and metadata extraction

6. **Configuration**:
   - `MapperConfig` (in `cfg/`): Base configuration
   - `SerializationConfig` / `DeserializationConfig` (in root `databind` package): Specific configurations
   - `MapperFeature`, `SerializationFeature`, `DeserializationFeature` (in root `databind` package): Feature flags
   - `PackageVersion` (in `cfg/`): Generated file containing version information

7. **Tree Model**:
   - `JsonNode` (in root `databind` package): Abstract base for all node types
   - `ObjectNode`, `ArrayNode`, `StringNode`, etc. (in `node/` package): Concrete node types.
     Note: 2.x's `TextNode` is named `StringNode` in 3.x
   - Alternative to POJO binding for dynamic structures

### Package Organization

- `tools.jackson.databind` - Core classes (ObjectMapper, configs, features)
- `tools.jackson.databind.ser` - Serialization infrastructure
- `tools.jackson.databind.deser` - Deserialization infrastructure
- `tools.jackson.databind.type` - Type system and TypeFactory
- `tools.jackson.databind.introspect` - Reflection and metadata
- `tools.jackson.databind.node` - Tree model (JsonNode hierarchy)
- `tools.jackson.databind.annotation` - Databind-specific annotations
- `tools.jackson.databind.json` - JSON-specific mapper (JsonMapper)
- `tools.jackson.databind.jsontype` - Polymorphic type handling
- `tools.jackson.databind.jsonFormatVisitors` - Schema generation visitors
- `tools.jackson.databind.exc` - Exception types
- `tools.jackson.databind.util` - Utility classes
- `tools.jackson.databind.module` - Module system
- `tools.jackson.databind.ext` - External type integrations

### Important Design Patterns

1. **Builder Pattern**: ObjectMapper uses immutable builder pattern (3.x change)
2. **Factory Pattern**: SerializerFactory and DeserializerFactory create handlers
3. **Caching**: Serializers/deserializers are cached for performance
4. **Context Objects**: SerializationContext and DeserializationContext carry state
5. **Visitor Pattern**: JsonFormatVisitorWrapper for schema generation

## Testing

### Test Structure

Tests are organized by functional area under `src/test/java/tools/jackson/databind/`:
- `deser/` - Deserialization tests
- `ser/` - Serialization tests
- `node/` - Tree model tests
- `type/` - Type system tests
- `introspect/` - Introspection tests
- `jsontype/` - Polymorphic type handling tests
- `convert/` - Conversion tests
- `format/` - Format-specific tests
- `mixins/` - Mixin annotation tests
- `module/` - Module system tests
- `objectid/` - Object identity tests
- `records/` - Java Records support tests
- `views/` - JSON Views tests
- `struct/` - Structural type tests
- `seq/` - Sequence (streaming read/write) tests
- `misc/` - Miscellaneous tests
- `cfg/`, `contextual/`, `access/`, `exc/`, `ext/`, `interop/`, `json/`, `jsonschema/`, `util/` - Other functional areas
- `tofix/` - Known failing tests (deferred fixes)
- `testutil/` - Test utilities and base classes (`@JacksonTestFailureExpected` lives in `testutil/failure/`)

### Test Utilities

Use `DatabindTestUtil` class (in `testutil/` package) which extends `JacksonTestUtilBase`:
- Provides common assertion methods
- Sample JSON documents and constants
- Helper methods for ObjectMapper creation
- JUnit 5 based (migrated from JUnit 4)

### `@JacksonTestFailureExpected`

Tests for known bugs that have not yet been fixed should be placed in the `tofix/` package and annotated with `@JacksonTestFailureExpected` (in addition to `@Test`). This annotation inverts the test outcome via `JacksonTestFailureExpectedInterceptor`:
- If the test **throws an exception** (the expected behavior for an unfixed bug), the test **passes**.
- If the test **passes without error** (meaning the bug was fixed), the test **fails** with a `JacksonTestShouldFailException` — signaling that the annotation (and possibly the `tofix/` placement) should be removed.

This ensures known-failing tests don't break the build, while automatically detecting when a fix makes them pass so they can be promoted to regular tests.

### JDK-Specific Tests

- `src/test-jdk21/java/` - Tests that require JDK 21+ features
- These are only compiled/run when building with JDK 21+

### Testing, misc

- Prefer text blocks (""" separator) over other mechanisms (like "a2q" or backslash escaping)
- Avoid "test" prefix in methods (legacy code has these)

## Version and Compatibility Notes

- **JDK Baseline**: Jackson 3.x requires JDK 17 minimum
- **Android SDK**: Jackson 3.0 requires Android SDK 34+
- **Package Namespace**:
  - Jackson 1.x: `org.codehaus.jackson.map`
  - Jackson 2.x: `com.fasterxml.jackson.databind`
  - Jackson 3.x: `tools.jackson.databind` (current)
- **Dependencies**:
  - `tools.jackson.core:jackson-core` (streaming API)
  - `com.fasterxml.jackson.core:jackson-annotations` (still 2.x groupId and `com.fasterxml.jackson.annotation` package)

## Branch Strategy

Active 3.x lines (three roles):
- `3.x` - **Development branch** (a.k.a. mainline / integration branch): ongoing work toward the next minor (3.4.0-SNAPSHOT). Exactly one.
- `3.3` - **Latest release branch**: the latest released minor (3.3.x), the line users are steered toward. Exactly one per major.
- `3.1` - **Maintenance branches**: older released minors still getting fixes. Zero or more.

`3.2` is **closed to releases**: there will be no more 3.2.x versions, so do not add release notes for it. Fixes are still merged through it, from `3.1` to `3.3`.

`3.0` is **closed**: it gets no PRs and no merges.

The asymmetry: one development branch, one latest-release branch, and zero-or-more maintenance branches behind it. As releases progress a branch ages down — when 3.4 ships, `3.3` becomes a maintenance branch and `3.4` becomes the latest release branch.

Fixes are **merged forward**: they land on the oldest affected line that the backport policy below allows and are merged up one step at a time toward `3.x` (e.g. `Merge branch '3.1' into 3.2`, then `Merge branch '3.2' into 3.3`, then `Merge branch '3.3' into 3.x`).

**Long-Term Support (LTS)** is an orthogonal designation, *not* reflected in branch names: a released line marked LTS keeps getting fixes well past the point a normal maintenance branch would be retired. Current LTS lines: `3.1`, `2.21`, `2.18`. A branch's LTS status is independent of its role above — `3.1` kept its LTS status after aging down from latest release branch to maintenance branch.

Legacy 2.x lines:
- `2.x` - Development branch, next minor 2.x version (2.24.0-SNAPSHOT)
- `2.23` - Latest release branch of 2.x
- `2.22`, `2.21`, `2.18` - Maintenance branches (`2.21` and `2.18` are LTS)

### Backport Policy

Which changes each line accepts as a direct target:
- `2.18` - Security fixes ONLY
- `2.21` - Security or critical fixes only
- `3.1` - Security and critical fixes, plus some safe correctness corrections
- `2.x` - Select safe correctness corrections (in addition to fixes merged forward from older lines). These must also go in `3.1`, since `2.x` merges forward into it
- `3.x` - Everything else: this is the default target, and such changes go against `3.x` only

`3.2`, `3.3`, `2.22` and `2.23` are not direct targets: they only get fixes merged through them.

## Maven Configuration

- Parent POM: `tools.jackson:jackson-base`, version-locked to the project version, which tracks the branch (`3.1.x-SNAPSHOT` on `3.1`, `3.4.0-SNAPSHOT` on `3.x`, ...)
- Generated file: `PackageVersion.java`, into `tools.jackson.databind.cfg` (via maven-replacer-plugin)
- Special profiles:
  - `java21` - Enables JDK 21+ test sources (`src/test-jdk21/java/`); auto-activated by `<jdk>[21,)</jdk>`
  - `errorprone` - Enables ErrorProne static analysis
  - `release` - Skips tests for release builds

### Required JVM Arguments

Tests require these JVM arguments (defined in pom.xml):
```
--add-opens=java.base/java.lang=tools.jackson.databind
--add-opens=java.base/java.util=tools.jackson.databind
```

## Code Style and Patterns

### When modifying serializers/deserializers:

1. Serializers should extend `ValueSerializer<T>` and override `serialize()`
2. Deserializers should extend `ValueDeserializer<T>` and override `deserialize()`
3. Check if contextual configuration is needed (override `createContextual()`, defined directly on `ValueSerializer`/`ValueDeserializer` in 3.x -- the 2.x `ContextualSerializer`/`ContextualDeserializer` interfaces are gone; `ContextualKeyDeserializer` remains for key deserializers)
4. Consider caching implications - deserializers are heavily cached

### When adding features:

1. Add feature flag to appropriate enum (`MapperFeature`, `SerializationFeature`, `DeserializationFeature`)
2. Update configuration classes to handle the feature
3. Add comprehensive tests in appropriate test package
4. Consider backward compatibility with 2.x if relevant

### When fixing bugs:

1. Find or create test that reproduces the issue (in `tofix/` package if deferred)
2. Ensure fix doesn't break existing tests

## Important Implementation Details

- **Thread Safety**: ObjectMapper is fully thread-safe and immutable in 3.x
- **Caching**: Root-level deserializers are always cached with full generic type info
- **Type Handling**: Use `TypeFactory` for creating `JavaType` instances with generics
- **Builder Pattern**: Always use builder for ObjectMapper construction in 3.x
- **Annotations**: Jackson annotations (2.x) are still in the `com.fasterxml.jackson.annotation` package (published under the `com.fasterxml.jackson.core` groupId)
