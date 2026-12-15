# Atomic Task — C1 Authoritative Source Recovery Gate — v2

**Task ID:** SSMS-SX-C0001-T01-C1-RECOVERY-GATE-v2  
**Run/Cycle/Turn:** 1 / 1 / 1 (retry of blocked C1; cycle index does not advance)  
**Component:** C1 — Candidate Sources and Provenance  
**Status:** WAITING_FOR_USER_INPUT

## Bootstrap order
1. Read the nine-turn constitutional amendment.
2. Read the canonical YAML footer schema.
3. Read the Stateless Turn Execution Contract.
4. Read the current state index.
5. Read the active atomic pointer.
6. Read this task.
7. Read the source register and its addendum.
8. Inspect only the exact user-provided ZIP or explicit authorization supplied for this task.

## Required base documents
- `research/ssms-sx/governance/SSMS_SX_NINE_TURN_CONSTITUTIONAL_AMENDMENT_v1.md`
- `research/ssms-sx/governance/YAML_STATE_PERSISTENCE_FOOTER_SCHEMA_v2.yaml`
- `research/ssms-sx/governance/SSMS_SX_STATELESS_TURN_EXECUTION_CONTRACT_v1.md`

## Required evidence
- `research/ssms-sx/provenance/CANDIDATE_SOURCE_REGISTER_CYCLE_0001_TURN_01.md`
- `research/ssms-sx/provenance/CANDIDATE_SOURCE_REGISTER_CYCLE_0001_TURN_01_ADDENDUM_01.md`
- Library artifact ID: `libfile_71a0c45c35dc8191aae2165d9ac5c6d2`

## User input gate
Proceed only if one of these is present:
A. The authoritative historical SSMS-SX ZIP containing at minimum `src/ssms_sx_validator.py` and `tests/test_validator.py`; or
B. Explicit user authorization to create a clean-room reimplementation under a new source identity, with no claim of historical continuity.

A file merely mentioned in chat, an unrelated prototype, or a remembered hash is not source bytes and does not satisfy this gate.

## Actions after input
For option A:
1. Inspect archive listing without executing code.
2. Verify expected paths.
3. Compute SHA-256 over extracted source bytes and compare with historical expected hashes.
4. Record exact match/mismatch and preserve original bytes.
5. Inspect verdict-selection logic and the two known failing tests.
6. Only then propose the smallest patch; do not apply until source identity is established.

For option B:
1. Assign a new clean-room project identity and provenance record.
2. Write tests first for missing raw results and incomparable benchmarks.
3. Add adversarial gate-matrix tests before implementation.
4. Implement only the deterministic offline validator; do not enable candidate execution or network retrieval.
5. Clearly separate all new test results from historical reported results.

## Stop conditions
If neither A nor B is provided, stop with WAITING_FOR_USER_INPUT. Do not advance to C2, do not claim C1 acceptance, and do not write validator code.

## Acceptance criteria
- User input type recorded.
- Source identity and hashes verified, or clean-room identity explicitly authorized.
- Historical and newly executed evidence kept separate.
- Next action and any blockers persisted in the evidence ledger.
