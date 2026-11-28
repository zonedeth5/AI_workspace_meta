# Release publication status

- **Source archive:** `scientific-claims-ledgers-maximizer_full_release_v2.zip`
- **Source archive size:** 2,466,060 bytes
- **Source archive SHA-256:** `d335b7237bd2624cedf8318198a10decb40422bb7777e7bb96d7816e1b0afbc6`
- **Archive entries:** 26 (19 non-ZIP files and 7 nested frozen-backup ZIP files)
- **Grand Cross-Run Merkle Root:** `c3d609e5e725da23e5a30805546468dd17f384b1084d755c67b8aef76f0d073b`
- **Public repository:** `zonedeth5/AI_workspace_meta`
- **Branch:** `scientific-claims-ledgers-maximizer`

## Published and verified

All 26 archive entries are present under `scientific-claims-ledgers-maximizer/` on the branch, byte-for-byte identical to the source archive. This was checked on 2026-11-28 by cloning the branch fresh from GitHub (commit `b4aeff9`) and comparing every file's path and SHA-256 against the extracted archive: 26 identical, 0 modified, 0 missing.

`sha256sum -c SHA256SUMS.txt`, run inside `scientific-claims-ledgers-maximizer/` on that clone, reports 25 of 25 entries OK. This covers the README, master index, both publishing scripts, seven run summaries, seven frozen snapshot manifests, and the seven nested frozen-backup ZIP files listed below.

| Run | File | Bytes | SHA-256 |
| --- | --- | ---: | --- |
| 01 | `frozen_backup_run_01_phfrl_v1_v2_precheckpoints.zip` | 473,100 | `f17dc87aad40b2fedf87cd484aaf7ace4cf39f1111115477de7bf842d6c21c56` |
| 02 | `frozen_backup_run_02_phfrl_v5_lean4_solidstate.zip` | 27,646 | `51548f3372464f38cea967d409c799c4462e951f3f2c63a55162d9bd2d7fbe9a` |
| 03 | `frozen_backup_run_03_omni_synth_track_a_parent.zip` | 7,425 | `7755b5f0ed520f89f1f2ee2da754a3903ff6f82a71903f9adde665175d70746a` |
| 04 | `frozen_backup_run_04_omni_synth_track_b_fork.zip` | 18,528 | `5c34f8f7a162b052f3c862e534d6e2f2332278129869930730b98a9960448f62` |
| 05 | `frozen_backup_run_05_omni_synth_track_c_backend_fork.zip` | 2,051,543 | `5a83bb81f417ba07e1b446fecc51e9be7f01f0e666ce3075d62e260382ae7937` |
| 06 | `frozen_backup_run_06_phfrl_v6_kickmix_and_successor.zip` | 33,364 | `0d48b9450ef22383a33a2721e7a08ae05d0a068fc4baffc24f3674e3e3f0c269` |
| 07 | `frozen_backup_run_07_auxiliary_ledgers_and_ingestion.zip` | 9,950 | `977eebdba0fca136dedbcb9925d697068158bfa69c5ed80a0f7ab9b50b996682` |

## Files on the branch that are not in the source archive

- `RELEASE_PUBLICATION_STATUS.md` (this file).
- `runs/run_01_phfrl_v1_v2_precheckpoints/frozen_backup_run_01_phfrl_v1_v2_precheckpoints_contents/run01_PHFRL_SUSY_Mutation_v2_Workspace_Backup_contents/skills/super-symmetrical-mutation/SKILL.md`, an extracted copy of the identical file inside the run 01 nested SUSY Mutation backup (SHA-256 `d69b945a218a5dcd7e94d47a8366f67cfc01ad4b248358c80f55d3569944f540`).

## Notes

- The original outer ZIP was intentionally not added to the repository, as requested.
- `publish_to_github.sh` and `publish_to_github.ps1` target a standalone repository, `zonedeth5/scientific-claims-ledgers-maximizer`, on branch `research-claims`. That repository did not exist when this was published, so the release lives on this branch of `AI_workspace_meta` instead.
- The same 26 files are also published at the repository root of the `research-claims` branch of `AI_workspace_meta` (commit `6bd3241`), laid out exactly as `publish_to_github.sh` produces them. A fresh clone of that branch was compared with the source archive on 2026-11-28: 26 identical, 0 modified, 0 missing, 0 extra, and `sha256sum -c SHA256SUMS.txt` reports 25 of 25 OK.
