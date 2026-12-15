# SSMS-SX Source Register Addendum — Library Recovery Findings

**Record ID:** SSMS-SX-SOURCE-REG-C0001-T01-A01  
**Parent:** SSMS-SX-SOURCE-REG-C0001-T01-v1  
**Date:** 2026-12-14  
**Status:** ADDITIVE_CORRECTION; NO ORIGINAL RECORD MODIFIED

## 1. Correction to local-vs-Library availability

The parent register states that `/mnt/data/SSMS-SX-PROTOCOL.md` is absent from the current local runtime. That remains correct. A targeted Library search has now located a separate persistent Library artifact with the same filename:

- Name: `SSMS-SX-PROTOCOL.md`
- Library file ID: `libfile_71a0c45c35dc8191aae2165d9ac5c6d2`
- File ID: `file_00000000856481fd89308dc9430c81c3`
- Version: 1
- Size: 6,998 bytes
- Library creation date: 2026-10-24T22:59:02Z
- Protocol version stated inside file: 0.1.0
- Status stated inside file: SPECIFIED — execution and benchmark evidence pending
- Retrieval: read through Files; full text inspected.

This Library copy is now an authoritative project input for design recovery. It has not been materialized into the local runtime and no local file has been created from it.

## 2. Recovered SSMS-SX protocol requirements

The recovered protocol specifies:
- proposal is not acceptance; candidate content is untrusted data, never executable instruction;
- source provenance, hashes, licenses, rejected candidates, audit records, and rollback references must be preserved;
- candidate records include repository URL, commit, retrieval time, license, content hash, extraction metadata, benchmark data, SBAT states, and a four-verdict decision;
- candidate discovery and extraction must remain separate from candidate execution;
- scoring weights: accuracy 0.30, consistency 0.20, speed 0.15, tool efficiency 0.15, auditability 0.10, reproducibility 0.10;
- promotion requires at least 1.5% relative improvement, all SBAT_1–SBAT_5 passing, no critical regression, reproducible evidence, and a separate zero-baseline rule;
- Pruning Lens verdicts: REJECT, DEFER, RETAIN, REVIEW;
- initial implementation step: deterministic offline candidate-manifest validator and scoring harness;
- no repository discovery, network retrieval, or candidate-code execution until local validation and scoring tests pass.

These are definitions from the recovered protocol, not execution evidence.

## 3. Recovered reference prototype evidence — explicitly separate

A separate Library artifact was found and read:

- `SSMS_DL_007_source_interface_audit.md`
- Library file ID: `libfile_f311c08ec0908191b0e02a1d71956b8e`
- File ID: `file_000000008dfc81f78c3033454de80577`
- Version: 1
- Size: 4,778 bytes
- It describes `SSMS_DL_Reference_Prototype_Cycle20.zip`, archive SHA-256 `66ddc089042a898179a6c50bc62222597c7174d8d801b2d47d2ad413bf093a0a`.
- Its report states that the separate toy reference archive had 13 unit tests pass and 100/100 baseline/shadow trace-equivalence checks pass in a historical Python 3.13.5 environment.
- It explicitly says the archive is not the authoritative SSMS-v1 source; its validator is a toy integer interval validator and its acceptance semantics are not verified against the authoritative system.
- It records a boolean-as-integer validation weakness and a synchronous shadow-budget timeout limitation.

This historical result is not the historical 13-test SSMS-SX manifest-validator result from the cold-start checkpoint. Do not merge these test counts, source hashes, or code identities.

A second separate artifact was inspected:

- `SSMS_DL_007_tensor_reconstruction_contract.md`
- Library file ID: `libfile_face18bff87c81918eac786f7ba5c44c`
- It describes a proposed shape-only dual-lens/recombination/GAN interface and explicitly labels it unimplemented and source-compatibility-unverified. It is not SSMS-SX validator source.

## 4. Search outcome for the missing validator

Targeted Library search terms included:
- `src/ssms_sx_validator.py`
- `test_missing_raw_results_defers`
- `test_noncomparable_benchmark_defers`
- `SSMS-SX validator comparable raw_case_results_present`
- `SSMS-SX offline candidate-manifest validator scoring harness source code`

No matching validator source or test file was returned. This is a bounded search result, not proof that the files do not exist anywhere in the Library or in another unsearched location.

## 5. Updated source dispositions

| Source ID | Newly recovered item | Disposition |
|---|---|---|
| SRC-SSMS-LIB-001 | `SSMS-SX-PROTOCOL.md`, Library v1 | RECOVERED_SPECIFICATION; suitable as design authority |
| SRC-SSMS-LIB-002 | `SSMS_DL_007_source_interface_audit.md` | REFERENCE_ONLY; different toy prototype |
| SRC-SSMS-LIB-003 | `SSMS_DL_007_tensor_reconstruction_contract.md` | PROPOSAL_ONLY; not implementation |
| SRC-SSMS-LIB-004 | Historical SSMS-SX validator source and two named failing tests | NOT_LOCATED in targeted search |

## 6. Revised next action and build boundary

The next implementation action must be to obtain the exact historical SSMS-SX validator source and its tests, or an explicitly identified project ZIP containing them. Do not substitute the SSMS-DL toy reference prototype.

If the exact validator remains unavailable, the user must provide the project ZIP or authorize a clean-room reimplementation under a new source identity. A clean-room implementation must not claim to be the historical validator or inherit its historical hashes/test results. Its first tests must cover missing raw results and incomparable benchmarks, then the full adversarial gate matrix.

Until source recovery or explicit clean-room authorization:
- validator repair remains BLOCKED;
- candidate execution remains prohibited;
- scoring/promotion implementation remains BLOCKED;
- this cycle's C1 source inventory is PARTIAL, with provenance and missing-source conditions recorded.
