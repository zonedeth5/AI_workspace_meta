# SSMS-SX Knowledge Claim — Atomic Bootstrap

**Claim ID:** SSMS-SX-GOV-C001-T001-CLM-001  
**Cycle:** 1 / Turn: 1 / Component: C1 (governance overlay)  
**Category:** DEFINITION + DERIVATION  
**Status:** PROPOSED — not empirically validated

## Claim
A stateless, pointer-governed turn can be bootstrapped reproducibly without conversational history when (and only when) its base-instruction read order, one immutable task reference, enumerated dependencies, acceptance criteria, stop conditions, and handoff state are all resolvable from persistent artifacts.

## Derivation
1. A worker cannot reliably execute task-specific instructions that are absent from its available context.
2. A stable pointer identifies the exact task document and its required inputs.
3. Immutable refs prevent task identity from drifting when a branch advances.
4. Explicit stop conditions prevent missing inputs from being silently replaced by assumptions.
5. Therefore, the pointer plus base documents can serve as a sufficient task-discovery interface, subject to successful resolution and integrity checks.

## Scope and limitation
This is a governance design claim, not evidence that every future turn will execute correctly. It does not establish that a referenced source is true, safe, licensed, or executable. It also does not remove the need for the full user-visible YAML footer.

## Falsification test
Give a fresh worker only the base read order, current state index, active pointer, task document, and enumerated inputs. The claim fails for that task if the worker must consult prior chat, guess a path/version, infer an unlisted dependency, or cannot determine the allowed scope and acceptance criteria.

## Current evidence
- The stateless execution contract, schema-v2 footer, state index, pointer, and C1 recovery task were created on the authorized work branch and fetched back.
- No independent cold-start worker test has been executed.
- SHA-256 values for task bytes were not computed in this turn; Git blob SHAs are recorded separately and are not represented as SHA-256.

## Next verification
Run a controlled cold-start handoff test after the user supplies the authoritative ZIP or authorizes clean-room work. Record exact inputs, unresolved references, and whether the worker can complete bootstrap without chat history.
