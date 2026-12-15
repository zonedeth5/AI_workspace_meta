# SSMS-SX Atomic Pointer Governance Amendment v1.0

**Status:** Additive governance amendment  
**Applies to:** SSMS-SX Architecture Harness  
**Parent:** SSMS-SX nine-turn constitutional amendment v1.0  
**New execution model:** Stateless, atomic-pointer-governed turns

## 1. Precedence and canonical footer
This amendment adds a mandatory stateless bootstrap and atomic handoff layer. It does not alter the nine-component cycle or the underlying acceptance gates.

The canonical footer successor is:
`research/ssms-sx/governance/YAML_STATE_PERSISTENCE_FOOTER_SCHEMA_v2.yaml`

Schema v2 preserves every v1 field and adds `atomic_execution` fields for base-read order, active/next pointers, immutable task references, environment bootstrap, and handoff verification. Schema v2 supersedes v1 for all turns beginning with its adoption. Schema v1 remains preserved as historical governance.

## 2. Base instructions must be read first
At the beginning of every turn, before interpreting the task or prior chat, read in order:
1. Nine-turn constitutional amendment.
2. Canonical footer schema v2.
3. Stateless Turn Execution Contract.
4. Current State Index.
5. Active atomic pointer.
6. Exactly one task document.
7. Only the dependencies explicitly enumerated by that task.

If any mandatory base artifact cannot be read or its immutable reference does not resolve, stop and mark the turn BLOCKED.

## 3. Stateless execution
Assume the next worker has no access to the prior conversation, hidden memory, or informal handoff. The state index and active pointer must carry all task-discovery information. Chat may report results but is not an authoritative task instruction source.

Each pointer resolves to one task, one component, one objective, and one bounded set of allowed actions. Task-specific instructions cannot override constitutional or safety constraints.

## 4. End-of-turn environment preparation
Before closing a turn:
- persist all required evidence and append-only records;
- create the next task document and pointer, or explicitly mark why that cannot yet be done;
- pin task and base-document refs to immutable commits wherever possible;
- verify the task and pointer by fetching them back;
- enumerate required inputs and their current status;
- declare whether the next turn can bootstrap without conversation history;
- do not advance the cycle counter while the current component remains blocked or unaccepted;
- emit the complete schema-v2 YAML footer as the final chat content.

A pointer may be marked READY only if the task exists, its immutable ref resolves, all mandatory base documents are resolvable, and all required inputs are either present or explicitly designated as user-input gates. A user-input gate may be prepared, but its status must be WAITING_FOR_USER_INPUT, not READY_FOR_EXECUTION.

## 5. Flattening rules
Keep the system compact by assigning one purpose to each artifact:
- Constitution: invariants and cycle rules.
- Footer schema: complete output/state contract.
- State index: compact pointer to current work.
- Atomic pointer: exact task and immutable refs.
- Task document: component-specific instructions.
- Evidence ledger: observations, results, provenance, and negative knowledge.

Do not duplicate long task instructions in the state index or footer. Do not delete historical content to flatten it. Use stable IDs and append-only revisions.

## 6. Current migration state
The current state index is:
`research/ssms-sx/state/CURRENT_STATE_INDEX_v1.yaml`

The active pointer is:
`research/ssms-sx/state/ACTIVE_TURN_POINTER_C0001_T0001_v2.yaml`

The active task is the C1 authoritative-source recovery gate. It is WAITING_FOR_USER_INPUT. The cycle remains at Run 1 / Cycle 1 / Turn 1. No C2 work is authorized until C1 is resolved or formally dispositioned under the nine-turn constitution.
