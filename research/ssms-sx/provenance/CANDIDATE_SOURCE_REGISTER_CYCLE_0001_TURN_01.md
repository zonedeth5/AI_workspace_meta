# SSMS-SX Candidate Source Register — Cycle 0001 / Turn 01

**Record ID:** SSMS-SX-SOURCE-REG-C0001-T01-v1  
**Protocol:** SSMS-SX  
**Workstream:** Architecture Harness  
**Component:** C1 — Candidate Sources and Provenance  
**Evidence cutoff:** 2026-12-14 (current session)  
**Status:** PARTIAL_INVENTORY; IMPLEMENTATION_SOURCE_NOT_LOCATED  
**Rule:** This register records observed repository/file metadata. Historical summaries and manifest assertions are not upgraded into current runtime verification.

## 1. Scope and disposition

The purpose of this turn is to establish a non-destructive source baseline before importing or modifying code. No candidate implementation has been accepted for execution. No license review has been completed for any potential code candidate.

| Source ID | Source | Observed state | Disposition |
|---|---|---|---|
| SRC-SSMS-LOCAL-001 | `/mnt/data/SSMS-SX/` | Directory absent in current runtime inspection | NOT_LOCATED |
| SRC-SSMS-LOCAL-002 | `/mnt/data/SSMS-SX-PROTOCOL.md` | File absent in current runtime inspection | NOT_LOCATED |
| SRC-SSMS-REPO-001 | `zonedeth5/Research-Loop-synthesized-test-`, `main` | Recursive tree contains only `README.md`; tree is not an SSMS-SX implementation | REFERENCE_ONLY |
| SRC-SSMS-REPO-002 | `zonedeth5/AI_workspace`, `main` | Private repository accessible through connected GitHub read; recursive tree has 81 entries; no validator or harness implementation located | SOURCE_ARCHIVE_AND_GOVERNANCE_REFERENCE |
| SRC-SSMS-REPO-003 | `zonedeth5/AI_workspace_meta`, `scientific-claims-ledgers-maximizer` | Recursive tree has 1,687 entries; SSMS-SX subtree contains governance documents only; no validator/tests/source implementation located | GOVERNANCE_REFERENCE_ONLY |

## 2. Repository identity and observed metadata

### SRC-SSMS-REPO-001 — historical public repository

- Repository: `https://github.com/zonedeth5/Research-Loop-synthesized-test-`
- Ref inspected: `main`
- Commit/tree SHA returned by recursive tree endpoint: `98138c4e6e5fba208580677ea9772e72dae01883`
- Tree entries: 1
- Observed path: `README.md`
- README blob SHA: `f8b35645a5cb6e4a2b2c0dc776c69347d4025377`
- Conclusion: no SSMS-SX validator or tests are present in this inspected tree.
- License: NOT_ASSESSED.
- Retrieval timestamp: current session, 2026-12-14; exact UTC time not captured in this record.

### SRC-SSMS-REPO-002 — private AI workspace

- Repository: `https://github.com/zonedeth5/AI_workspace`
- Ref inspected: `main`
- Commit SHA: `2c4b570bff1fed08011a8b4c68cb38a7157cebf3`
- Commit date reported by GitHub: `2026-12-08T14:11:15Z`
- Tree SHA: `083320b2ac3d3357210b43ad2b47a4cc9e8fb78a`
- Recursive tree entries: 81; truncated: false.
- No `ssms_sx_validator.py`, `test_validator.py`, or architecture-harness source tree was found by path inventory.
- Relevant source-archive material observed:
  - `Independent_Evidence_Library/IEA-0001/02_MANIFESTS/SOURCE_MANIFEST_IEA-0001_v0.6.json`
    - Git blob SHA: `c879885d1e53ff19a2855230e598b5f9e891b83f`
  - `Independent_Evidence_Library/IEA-0001/02_MANIFESTS/IEA-0001-READBACK-SSMS-DL-007-2026-12-08.json`
    - Git blob SHA: `caf76742d4e43c3e3120e4c833386f20f5c1e368`
  - `Master_Claim_Ledger_Omni_Synthesis_Project_2026_11_04/governance/PROCESS_ARCHITECTURE_INDEX_v1.md`
    - Git blob SHA: `7c8121e36b25acb5af37283911289dca244039ce`
  - `Master_Claim_Ledger_Omni_Synthesis_Project_2026_11_04/processes/source-ingestion/SOURCE_INGESTION_PROCESS_CONSTITUTION_v1.md`
    - Git blob SHA: `8f593b807f1e80b4c205830781816cdf1e85090b`
- These are provenance/process references and evidence-archive manifests, not executable SSMS-SX candidate code.
- The v0.6 manifest reports eight persistent source copies with readback verification and six source/copy pairs independently re-materialized and rehashed. This is a historical manifest assertion; this turn did not independently re-materialize those Library files or recompute their hashes.
- The readback receipt itself states that its evidence ceiling is byte identity for the two retrieved version-1 snapshots only, not scientific validity or completeness.
- License: NOT_ASSESSED for the archive's underlying source assets; do not treat archive presence as permission to execute or redistribute.

### SRC-SSMS-REPO-003 — metadata/governance repository

- Repository: `https://github.com/zonedeth5/AI_workspace_meta`
- Ref inspected: `scientific-claims-ledgers-maximizer`
- Recursive tree entries: 1,687; truncated: false.
- SSMS-SX subtree observed:
  - `research/ssms-sx/governance/SSMS_SX_NINE_TURN_CONSTITUTIONAL_AMENDMENT_v1.md`
  - `research/ssms-sx/governance/YAML_STATE_PERSISTENCE_FOOTER_SCHEMA_v1.yaml`
- This is governance only. No validator, tests, package configuration, benchmark runner, or adapter implementation was located in the inspected SSMS-SX subtree.
- License: repository-level license status not assessed in this turn; no code import authorized.

## 3. Source-archive manifest entries relevant to future provenance work

The following source records are copied here as manifest-reported metadata only. The underlying binary/text assets were not fetched or executed in this turn.

| Asset | Manifest-reported bytes | Manifest-reported SHA-256 | Classification |
|---|---:|---|---|
| GA-ADV theory PDF | 586,235 | `643910a984e3e03adb4e7b99012d2af3f62b986c79b276e911d0aa30e7a1ee30` | Theory/reference |
| GA-ADV extracted fork text | 84,615 | `6c61c4aa5d363372a9631fe18aa03f5f21b388a97cbb222dc95537a33d2fd8a5` | Theory/reference |
| Master Unverified Scientific Claims Chronology | 229,624 | `6da83b20b02cdcaee45f6e1050913b4911b1026788253f18db49bbd3946c9061` | Claim ledger/reference |
| PHFRL-LIVING-SC | 5,160 | `75a5d5f7325185272a8e9ea18e8f2443817934934aa60092763eeaf15b9aa46c` | Process/schema reference |
| PHFRL canonical ledger v3.0 | 24,454 | `9a380d2fa95891329de8c4687503703bc82aa3ad84ac2bd253953009e7ef8873` | Claim ledger/reference |
| SSMS-DL-007 state record | 2,294 | `7d9280b085688bef1ea2803bdf5611e1c2223cfc2ac0f6effaaef415466cc7d2` | State/provenance reference |
| HOLS whitepaper text extract | 60,792 | `d6614fe196173ebb5ed6adf230df9682fa7dae48ea85ed6600ffb77b8855e239` | Theory/reference |
| HOLS whitepaper PDF | 126,279 | `98cb4aae178a2334d9106108ee69eb043ebcb952b36c53e48672f87cf1837ef1` | Theory/reference |

## 4. Provenance rules adopted for the registry

For every future candidate source, capture:

1. Stable source ID and candidate ID (separate namespaces).
2. Exact repository URL/path or Library file ID/path.
3. Owner/author where known.
4. Retrieval timestamp as actually observed.
5. Commit, tag, version, or Library version ID.
6. Git blob SHA for repository files; SHA-256 and byte count only when actually computed from bytes.
7. License identifier and permission status; unknown means BLOCKED for execution/redistribution until resolved.
8. Parent candidate and transformation lineage.
9. Copy/extraction method and destination.
10. Verification stage: DISCOVERED, RETRIEVED, COPIED, BYTE_VERIFIED, PARSED, INDEXED, INDEPENDENTLY_REVIEWED.
11. Evidence ceiling and unresolved limitations.

A Git blob SHA is not interchangeable with a SHA-256 digest of the downloaded file bytes. A manifest-reported hash is not a newly recomputed hash. Repository visibility does not establish a license. A source archive does not establish that its contents are complete or correct.

## 5. Turn-1 findings and blockers

**Observed:**
- No local validator project exists at the historical path in this runtime.
- The historical public repository inspected contains only a README.
- The private AI_workspace main branch contains useful evidence archive manifests and process/governance references but no validator implementation.
- The current AI_workspace_meta branch contains the newly persisted SSMS-SX governance but no harness implementation.

**Not established:**
- Whether the validator exists in another branch, another repository, an older commit, a Drive/Library artifact, or an email attachment.
- Whether any of the archived source materials have licenses permitting code reuse or execution.
- Whether the historical source hashes match any currently accessible bytes.
- Whether the historical 13-test result is reproducible.

**Prerequisite correctness blocker:**
The validator defects involving missing raw benchmark results and incomparable benchmarks remain unresolved. Do not build the acceptance controller on an unverified validator.

## 6. Next action

Continue Cycle 1 / Turn 1 only if a relevant candidate source is found in another authorized branch/repository or Library artifact. Otherwise close this source-inventory turn as PARTIAL with the above gaps preserved, then proceed to Turn 2 (Isolation Layer) only after the user-authorized cycle order is maintained. Validator repair remains a prerequisite blocker and must be scheduled against the actual source when located.
