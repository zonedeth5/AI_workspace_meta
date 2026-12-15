# Atomic Task — C1 Candidate Sources and Provenance

**Task ID:** SSMS-SX-C0001-T01-C1-SOURCE-PROVENANCE-v2  
**Component:** C1 — Candidate Sources and Provenance  
**Run/Cycle/Turn:** 1 / 1 / 1  
**Status:** PARTIAL — historical validator source not located  
**Authority:** SSMS-SX Stateless Turn Execution Contract v1.0

## Objective
Establish a source-of-truth inventory for SSMS-SX implementation artifacts and recover the authoritative historical validator and tests without substituting unrelated prototypes.

## Mandatory boot order
1. `research/ssms-sx/governance/SSMS_SX_NINE_TURN_CONSTITUTIONAL_AMENDMENT_v1.md`
2. `research/ssms-sx/governance/YAML_STATE_PERSISTENCE_FOOTER_SCHEMA_v1.yaml`
3. `research/ssms-sx/governance/SSMS_SX_STATELESS_TURN_EXECUTION_CONTRACT_v1.md`
4. Current state index and active pointer.
5. This task document.
6. Existing source register and addenda listed under Required inputs.

## Required inputs
- `research/ssms-sx/provenance/CANDIDATE_SOURCE_REGISTER_CYCLE_0001_TURN_01.md`
- `research/ssms-sx/provenance/CANDIDATE_SOURCE_REGISTER_CYCLE_0001_TURN_01_ADDENDUM_01.md`
- Library artifact `SSMS-SX-PROTOCOL.md`, Library file ID `libfile_71a0c45c35dc8191aae2165d9ac5c6d2`.
- Historical source identity claims and hashes from the cold-start handoff:
  - validator SHA-256: `a41713fca0327057dc11a56dc2b61c8135578a7ddde0b14467e7b7ff325399b5`
  - tests SHA-256: `b4bce4a6a25b29e8da362b59389c27798f373b95e47d2c9fe065b8f66396433b`
  - README SHA-256: `fdf06d18eb286cc29100bf975946681b7510822238a71862c54ced832426fe40`
- Expected historical test names:
  - `test_missing_raw_results_defers`
  - `test_noncomparable_benchmark_defers`

## Allowed scope
- Inspect and inventory user-provided, Library, and authorized repository source artifacts.
- Verify source bytes and hashes when actual bytes are available.
- Record provenance, licensing status, source identity, exact refs, and missing evidence.
- Ask for the authoritative ZIP or obtain explicit user authorization for a clean-room implementation under a new identity.

## Prohibited scope
- Do not substitute `SSMS_DL_Reference_Prototype_Cycle20.zip` or the tensor reconstruction proposal for the SSMS-SX validator.
- Do not claim historical source continuity for a clean-room implementation.
- Do not patch, execute, or test code until the authoritative source is recovered or clean-room implementation is explicitly authorized.
- Do not claim the historical 13-test result as freshly executed evidence.
- Do not promote candidates or enable network discovery/retrieval/candidate-code execution.

## Acceptance criteria
1. Every located candidate source has an immutable identity and provenance record.
2. Historical validator/tests are either recovered and hash-checked, or explicitly marked NOT_LOCATED after bounded searches with search scope recorded.
3. The two known defect conditions remain explicit:
   - `benchmark.comparable is not True` must not produce RETAIN.
   - `benchmark.raw_case_results_present is not True` must not produce RETAIN.
4. No unrelated prototype is misclassified as authoritative.
5. Missing source or clean-room authorization is recorded as a blocker.
6. Evidence and status are appended without altering prior registers.

## Stop conditions
Stop and record BLOCKED if source bytes are missing, hashes cannot be verified, licensing/provenance is ambiguous, or the only available code is an explicitly non-authoritative prototype.

## Handoff requirements
Before closeout, create a new immutable pointer for the next action. If C1 remains blocked, the next pointer must be a C1 recovery/authorization task and must not advance the cycle turn. It must identify the exact requested user input (authoritative project ZIP, or explicit clean-room authorization), base read order, and all preserved evidence refs.
