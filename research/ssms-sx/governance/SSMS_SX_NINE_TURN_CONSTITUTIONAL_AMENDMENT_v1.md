# SSMS-SX Architecture Harness — Nine-Turn Constitutional Amendment v1.0

**Protocol:** SSMS-SX  
**State schema:** SSMS-SX-COLD-STATE-v1  
**Amendment:** SSMS-SX-9T-CONSTITUTION-AMD-001  
**Status:** Additive successor; authoritative for SSMS-SX architecture-harness execution  
**Anchor:** ⟦Q7R∷AXIOM∷41N⟧  
**Supersedes:** The 123-turn PHFRL audit turn model only where it was incorrectly applied to SSMS-SX architecture-harness execution.

## 1. Constitutional authority and scope

This amendment establishes the recurring nine-turn architecture-component cycle for the SSMS-SX Architecture Harness. It corrects the prior application of a 123-turn flattened sequence to architecture-harness work.

The nine-turn cycle is authoritative for SSMS-SX architecture implementation, inspection, validation, and integration. Each turn represents one distinct architectural component. After Turn 9, the cycle closes, its state is preserved, and the next cycle begins at Turn 1.

This amendment does not convert PHFRL mathematical-claim auditing into architecture-component work. PHFRL claim audits retain their own stable claim IDs and evidence records. They may inform the architecture only when the source is an authorized claim ledger or an artifact actually present in an authorized AI_workspace repository, and the transfer is explicitly recorded.

The earlier PHFRL 123-turn governance artifact remains preserved as historical input for the PHFRL audit it originally governed. Its flattened 123-turn counter is not the SSMS-SX architecture-harness cycle counter. No historical file is deleted or silently rewritten by this amendment.

## 2. Mandatory nine-turn cycle

Every architecture-harness cycle contains exactly these nine ordered turns:

| Turn | Component | Required work product |
|---:|---|---|
| 1 | Candidate Sources and Provenance | Candidate intake record, source/version identity, retrieval metadata, license status, content hashes, parentage, and provenance gaps. |
| 2 | Isolation Layer | Declared trust boundary, sandbox/isolation design or inspection, resource limits, access controls, and isolation tests or explicit blockers. |
| 3 | Architecture Adapter | Interface contract, adapter behavior, unsupported/missing/failed/semantically changed feature records, and adapter tests. |
| 4 | Benchmark Runner | Versioned benchmark definition, matched conditions, raw per-case results, runtime/resource/error metadata, and comparability disposition. |
| 5 | Scoring Engine | Metric definitions, directionality, validation, normalized values, score derivation, and adversarial score tests. |
| 6 | SBAT Independent Audit | Independently recorded evidence, consistency, benchmark-integrity, safety/regression, and reproducibility checks. |
| 7 | Four-Verdict Pruning Lens | Evidence-backed REJECT, DEFER, RETAIN, or REVIEW disposition, with rationale and references. |
| 8 | Acceptance Controller | Gate-by-gate promotion eligibility, relative-improvement calculation, approval, and rollback assessment. |
| 9 | Mutation Registry and Knowledge Archive | Append-only mutation and knowledge records, rejected/failed branch preservation, cycle integration, coverage reconciliation, and handoff packet. |

The assigned component is the primary objective of its turn. Adjacent components may be consulted when necessary, but a turn must not silently absorb another component's independent deliverable. If a dependency blocks the assigned work, record the blocker and the smallest next action; do not skip ahead and mark the component complete.

## 3. Cycle reset and continuity rules

1. The cycle turn counter is 1 through 9. No tenth architecture turn exists within a cycle.
2. After Turn 9, mark the cycle CLOSED only when the archive and handoff acceptance checks have been addressed. If any are incomplete, mark the cycle CLOSURE_BLOCKED; do not claim closure.
3. Preserve the full closed-cycle record, raw evidence, rejected candidates, failed tests, and unresolved items.
4. Begin the next cycle at Turn 1 with a new cycle identifier and a fresh evaluation iteration. Carry forward unresolved items by stable ID; do not erase or silently reclassify them.
5. The cycle reset resets only the cycle-local turn index. It does not reset run identity, claim IDs, candidate IDs, mutation history, evidence history, or global unresolved-work queues.
6. A new run is created only when the objective or evaluation workspace is materially new and explicitly identified. Do not increment the run merely because a cycle resets.
7. Work that exceeds one nine-turn cycle remains queued across cycles. Never compress distinct architecture components into one turn to meet a cycle boundary.
8. Administrative governance amendments, initialization, and recovery are recorded as work_type GOVERNANCE or work_type INITIALIZATION; they must not be misrepresented as completed architecture-component turns.

## 4. One-turn contract

Every turn must:

1. State the run, cycle, turn, assigned component, and one concrete objective.
2. Identify the exact source artifacts and inputs being used.
3. Inspect the actual available files, tools, repository state, and execution environment before relying on them.
4. Perform one bounded change, derivation, or verification.
5. Preserve source provenance, assumptions, and exact outputs needed to reproduce the result.
6. Separate observation from interpretation and hypothesis.
7. Record counterexamples, failures, alternative explanations, confounders, and falsification conditions where relevant.
8. Distinguish proposed, authored, applied, executed, tested, independently reproduced, and verified states.
9. Record whether acceptance criteria passed, failed, were deferred, or were not run.
10. State one next concrete step.
11. Emit the complete mandatory yaml_state_persistence_footer in the chat response on every single turn, including turns that are blocked, administrative, initialization, recovery, or cycle-closing turns.

The footer must be included in the assistant's user-visible chat response. Saving it only in a repository, file, tool call, automation, hidden state, or handoff document does not satisfy this requirement. Do not replace it with a short summary, partial footer, or reference to a prior footer.

## 5. Evidence and epistemic invariants

Apply the following categories to consequential claims:

- DEFINITION: declared terms, interfaces, schemas, and rules.
- DERIVATION: conclusions derived from stated premises.
- OBSERVATION: directly observed tool, file, or runtime output.
- SIMULATION: synthetic or simulated output.
- EMPIRICAL: result of an actual execution or experiment with recorded conditions.
- EXTERNAL: information from external documentation or sources.

For each consequential claim, preserve its stable ID, exact scope, category, source/provenance, method, assumptions, observations, uncertainty, confounders, alternatives, falsifier, verification status, and next test.

Mandatory distinctions:
- Simulation is not empirical evidence.
- Correlation does not establish causation.
- Confidence does not establish correctness.
- Reviewer agreement does not establish truth.
- A passing unit test does not establish general correctness.
- A score does not establish improvement unless the comparison is valid.
- A generated artifact is not a verified artifact.
- A planned repository write is not a successful repository write.
- Tool capability descriptions do not establish current tool availability.
- Formal proof of an abstraction does not establish that the abstraction matches a deployed system.

## 6. Architecture acceptance invariants

The architecture pipeline remains:

Candidate Sources → Provenance → Isolation → Architecture Adapter → Benchmark Runner → Scoring Engine → SBAT Audit → Pruning Lens → Acceptance Controller → Mutation Registry → Knowledge Archive

No weighted score overrides a mandatory hard gate.

The four Pruning Lens verdicts are exactly:
- REJECT: a specific hard-rule contradiction is established.
- DEFER: required evidence, proof, source material, or execution is missing.
- RETAIN: applicable hard constraints pass and the candidate may continue; this is not promotion.
- REVIEW: applicable rules conflict or are underspecified.

Promotion requires valid provenance and permitted use, comparable evaluation, raw per-case evidence, required SBAT passes, no disqualifying hard violations, reproducible score, at least 1.5% relative improvement under the declared formula and a valid denominator, required approval, and a rollback plan. Baseline-zero cases must be explicitly handled.

## 7. Process-improvement allocation and source restriction

The target process/governance improvement allocation is 10% of available per-turn work budget. Actual compute telemetry must be separately recorded. If no reliable telemetry exists, record NOT_MEASURED; do not claim that 10% was actually consumed.

Process adaptations may be sourced only from:
1. the user's claim ledgers; and
2. artifacts actually present in authorized AI_workspace repositories.

Every adaptation record must identify source paths or claim IDs, observed failure mode, rationale, expected benefit, regression risk, acceptance test, outcome, and status (PROPOSED, ACCEPTED, REJECTED, or DEFERRED). Keep process changes distinct from scientific claim dispositions. Preserve prior versions and rejected proposals.

## 8. Preservation, mutation, and repository rules

- Preserve original artifacts and prior governance versions.
- Make amendments additive unless an explicitly authorized mutable section is being revised.
- Never overwrite a parent candidate with a mutation.
- Preserve rejected candidates, failed tests, raw benchmark records, counterexamples, and negative knowledge.
- A file is created only after its existence is observed.
- A test is passing only after execution output supports that result.
- A repository change is persisted only after the remote operation succeeds and the changed file is fetched back or otherwise independently verified.
- Report exact paths, branch, commit identifiers, and verification evidence when available.
- If repository access is unavailable, provide the proposed content and record the blocker; do not claim persistence.

## 9. Mandatory YAML state footer — constitutional output requirement

The canonical footer schema is maintained in:

research/ssms-sx/governance/YAML_STATE_PERSISTENCE_FOOTER_SCHEMA_v1.yaml

Every assistant turn must end with a complete fenced YAML block named yaml_state_persistence_footer. The output must include every top-level and nested field in the canonical schema. Fields that do not apply must remain present with explicit values such as null, [], false, NOT_APPLICABLE, or NOT_MEASURED. Do not omit fields because they are empty.

The footer is a serialized checkpoint for the current turn, not an aspirational template. Update counters, status, completed work, observations, hypotheses, failures, blockers, artifacts, claims, process improvements, persistence, agent coordination, and next-turn details to match what was actually observed.

The footer must be the final content of every research response. No prose, citation, or other component may follow it. The YAML must be syntactically valid and must not contain invented hashes, commits, tool results, test results, or file states.

## 10. Current implementation boundary

This amendment defines governance. It does not itself prove that the validator is repaired, that the full harness exists, that tests pass, that the sandbox is secure, or that candidates have been evaluated. The known validator defects remain open until the actual source is inspected, the minimal correction is applied, and the full relevant test suite is executed with observed output.

The earliest incomplete architecture-harness work remains Turn 1: inspect actual candidate-source/provenance artifacts and establish the source/provenance baseline. Validator repair remains a prerequisite correctness task and must be recorded as a blocker or prerequisite under the relevant work item; it must not be falsely marked complete.

## 11. Amendment precedence

For SSMS-SX architecture-harness execution, this nine-turn amendment and its canonical footer schema take precedence over any earlier instruction that applies the PHFRL 123-turn flattened sequence to the architecture harness. The PHFRL 123-turn document remains historically preserved and may continue to govern its separate PHFRL mathematical audit where applicable.

No other project, agent, or automation is silently reassigned by this amendment. Agent instructions may be updated only through an authorized, explicit operation, and each agent must receive the same cycle definition, component ownership, stable counter, and mandatory chat-footer requirement.
