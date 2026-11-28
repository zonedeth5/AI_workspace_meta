# Scientific Claims Ledgers Maximizer

A non-destructive, cryptographically verifiable archive and execution framework for auditing, formalizing, and cross-verifying scientific, mathematical, physical, and AI mechanistic-interpretability claims across multi-track research runs.

- **Grand Cross-Run Merkle Root**: `c3d609e5e725da23e5a30805546468dd17f384b1084d755c67b8aef76f0d073b`
- **Anchor Chain**: `# ⟦Q7R∷AXIOM∷41N⟧ / ⟦SUSY_ANCHOR::Ω_7749_Ξ_PHFRL_ZYGOTE⟧`
- **Provenance Policy**: Strictly additive and read-only on upstream archives. All source Google Drive workspaces and the read-only visual anchor (`AF1QipPxg6X6QCbOGnDV8eNcrfaeO0bo7QgisTaGqkHV`) remain unmodified.

---

## 1. What This System Does

**Scientific Claims Ledgers Maximizer** combines four interlocking governance protocols so that every claim promoted into a ledger is independently stress-tested, reproducibly simulated or formally proved, and cryptographically chained:

1. **PHFRL (Persistent High-Fidelity Research Loop, v1–v6.1)**: Structures long-horizon research into deterministic, recoverable cycles with explicit falsification pathways, state persistence footers (`Yaml_persistence_footer`), and Merkle-chained manifests.
2. **Dual-DAG Epistemic Certification (`ArtifactBridge` v1.1)**: Separates the **Execution DAG** (computations, scripts, simulations) from the **Epistemic DAG** (certified claims) using derivation-stripped SHA-256 bridge contracts verified for acyclicity via Kahn's topological sort.
3. **3-Pass Verification Pipeline (`Builder -> Red-Team -> Verifier`)**: Every candidate claim undergoes a numerical/analytical build pass, an adversarial red-team failure-mode test (e.g., shrinkage, spectral divergence, subspace saturation), and an independent verification gate ($P(\text{True}\mid E) > 0.70$ for ledger indexing; $P > 0.95$ for architectural adoption).
4. **10% Contribution-Share Meta-Adaptation**: Allocates 10% of per-turn effort (strictly a share of contribution, never a forced minimum numeric gain threshold) to extracting Turn Adaptation Rules (`M_n` / `U_n`) evaluated with $N=2,000$ paired Before-vs-After ablations.

---

## 2. Run Catalog (All 7 Runs & Frozen Backups)

Each run directory under `runs/` contains a human-readable `RUN_SUMMARY.md`, a machine-readable `frozen_snapshot_manifest.json`, and a compressed `frozen_backup_<run_id>.zip` archive.

| Run Folder | Track / Scope | Archived Files | Highlights |
| --- | --- | ---: | --- |
| `runs/run_01_phfrl_v1_v2_precheckpoints/` | `PHFRL-PRECHECKPOINTS` | 6 | PHFRL v1.0–v2.0 persistence ledgers, hyper-compressed checkpoint v1.0, SUSY Mutation v2 workspace backup, visual checkpoint v1.7, Cycles 384–385. |
| `runs/run_02_phfrl_v5_lean4_solidstate/` | `PHFRL-V5-LEAN4` | 3 | Unsharded `Master_Lean4_Formal_Proof_Compilation_Ledger_v5.0` (28 formal theorems), Omega Monolith Lean 4 Codex, and solid-state jumpstart audit. |
| `runs/run_03_omni_synth_track_a_parent/` | `OMNI-SYNTH-TRACK-A` | 2 | Parent Master Claim Ledger through Turn 131 (`Part_254`, `MCL-18996..18998`, `UGA-EH v1.58`, `375` active rules). |
| `runs/run_04_omni_synth_track_b_fork/` | `FORK-TRACK-B-PSUDA` | 4 | Parallel Fork Track B (`371` active rules) and PSUDA 1.5 checkpoints (`PSUDA-005..PSUDA-089`). |
| `runs/run_05_omni_synth_track_c_backend_fork/` | `FORK-TRACK-C` | 1,020 | Agnostic Frozen-Snapshot Backend Fork across **204 turns** (Turns 131–334, `Part_457_FORK_C`, `MCL-19605-FC..19607-FC`, `UGA-EH v3.61-FORK-C`, `983` active rules, all 204 frozen snapshot directories preserved intact). |
| `runs/run_06_phfrl_v6_kickmix_and_successor/` | `PHFRL-V6-KICKMIX` | 5 | Verifiable quantum circuit compilation (`CAND-INPLACE-01-V4A`: `135Q`, `2,583 CCX`, `275 Z_POW`, max scaled error `4.4434e-08 <= 2^-24`), CDL-KICKMIX v6.1 definitions, and Successor Cycle 009 fork kit. |
| `runs/run_07_auxiliary_ledgers_and_ingestion/` | `AUXILIARY-LEDGERS` | 3 | ULST Page Ledger (`ULST-PAGE-001`), Unified Architecture Ingestion Ledger v2, and `AI_Workspace` GitHub ingestion bootstrap. |

Full provenance links and cross-run digests are listed in [`MASTER_RUN_INDEX.md`](MASTER_RUN_INDEX.md).

---

## 3. Quick Start: Verifying & Exploring the Ledgers

### Verify Cryptographic Integrity
Every file in this repository is listed in [`SHA256SUMS.txt`](SHA256SUMS.txt). To verify all summaries, manifests, and frozen `.zip` backups locally:

**Linux / macOS:**
```bash
sha256sum -c SHA256SUMS.txt
```

**Windows (PowerShell):**
```powershell
Get-Content SHA256SUMS.txt | ForEach-Object {
    $parts = $_ -split '  ', 2
    $actual = (Get-FileHash $parts[1] -Algorithm SHA256).Hash.ToLower()
    if ($actual -ne $parts[0].ToLower()) { Write-Error "MISMATCH: $($parts[1])" }
}
Write-Host "All SHA-256 checksums verified."
```

### Inspect a Frozen Snapshot Manifest
Each run's `frozen_snapshot_manifest.json` records:
- `run_merkle_root`: Deterministic SHA-256 root over all archived entries.
- `frozen_backup_sha256`: Checksum of the accompanying `.zip` backup.
- `read_only_sources`: Verbatim Google Drive folder/file IDs and URLs.

---

## 4. How to Fork or Run a New Non-Destructive Cycle

If you want to extend this ledger system on your own claims or fork an existing track:

1. **Keep Upstream Tracks Read-Only**: Never edit or overwrite historical `Part_N` ledgers or `frozen_snapshot_manifest_turnN.json` files. Always create a new track directory or `Part_(N+1)` file.
2. **Hydrate & Chain**: Load the previous turn's `frozen_snapshot_manifest_turnN.json` and pass its `canonical_digest` and `cumulative_chain_merkle_root` into your next turn's manifest.
3. **Run the 3-Pass Audit**: For every new batch of 3 claims, execute a deterministic Python/NumPy script that tests both the positive proposition and an explicit red-team falsification boundary, then assert Kahn acyclicity over the Dual-DAG bridge graph.
4. **Seal with `Yaml_persistence_footer`**: End every generated Markdown ledger and turn report with the standardized `Yaml_persistence_footer`, partitioning upgrades into three mutually exclusive fields:
   - `verified_upgrades_on_fact`
   - `simulated_upgrades_with_observed_effects`
   - `policy_or_other_upgrades`

---

## 5. Repository Layout

```text
scientific-claims-ledgers-maximizer/
├── README.md
├── MASTER_RUN_INDEX.md
├── SHA256SUMS.txt
├── publish_to_github.ps1
├── publish_to_github.sh
└── runs/
    ├── run_01_phfrl_v1_v2_precheckpoints/
    ├── run_02_phfrl_v5_lean4_solidstate/
    ├── run_03_omni_synth_track_a_parent/
    ├── run_04_omni_synth_track_b_fork/
    ├── run_05_omni_synth_track_c_backend_fork/
    ├── run_06_phfrl_v6_kickmix_and_successor/
    └── run_07_auxiliary_ledgers_and_ingestion/
```

---

## 6. License & Citation

This archive is published for open scientific verification and reproducible AI interpretability research. When citing specific claims or Lean 4 formalizations, reference the primary academic source alongside the corresponding `MCL-N-FC` / `CLAIM-INDEX-N` identifier and `run_merkle_root`.
