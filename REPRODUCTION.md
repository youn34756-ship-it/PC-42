# PC-42 reviewed standalone file and historical reconstruction

The reviewed standalone file is submission/Solution.lean at source commit 7facc36cad10b42a2173d33243d4f1f55fc1d1d7.
Its SHA-256 is e7fc722179e22c7c8e09c6cf79661a90d0847c5ccf7738e9faa83089f6b90e17.

## Verify the exact reviewed file

Use the official PC-000042 task package, Lean 4.35.0 and its prebuilt comparator environment. Run these commands in a POSIX shell. Set TASK to your local official tasks/PC-000042 directory.

~~~sh
git clone https://github.com/youn34756-ship-it/PC-42.git pc42-review
cd pc42-review
git checkout 7facc36cad10b42a2173d33243d4f1f55fc1d1d7
mkdir -p reviewed-submission
git show 7facc36cad10b42a2173d33243d4f1f55fc1d1d7:submission/Solution.lean > reviewed-submission/Solution.lean
printf '%s  %s
' 'e7fc722179e22c7c8e09c6cf79661a90d0847c5ccf7738e9faa83089f6b90e17' 'reviewed-submission/Solution.lean' | sha256sum --check
python3 -I "$TASK/tests/verifier/check.py" "$(pwd)/reviewed-submission"
~~~

The git-show extraction preserves the repository blob bytes even when a local Git checkout converts line endings. The hash check precedes verification. This recipe uses the committed standalone file directly. The builder is used for the historical reconstruction described below.

## Bindings of the recorded results

| Record | Source artifact | SHA-256 |
|---|---|---|
| full-check.json, local L4, 117 seconds | Historical reconstruction from proof-module commit 1835010e14fa9b177653107691a1e057977e5827; record published in commit 60e7c8a13f7756f2aa0e130d92d1806da929a62c | e10779594ea9e822c52d352e16f879a3cb94713060a0a37827192c8140dbb3b9 |
| verification/pinned-original-109s.json, retained local L4, 109 seconds | Reviewed standalone file at 7facc36cad10b42a2173d33243d4f1f55fc1d1d7 | e7fc722179e22c7c8e09c6cf79661a90d0847c5ccf7738e9faa83089f6b90e17 |
| Official issue #156 attempt 2, L4, 272 seconds | The official intake identifies 7facc36cad10b42a2173d33243d4f1f55fc1d1d7 as its checked commit, submission/Solution.lean | e7fc722179e22c7c8e09c6cf79661a90d0847c5ccf7738e9faa83089f6b90e17 |

The retained execution log at 2026-12-03 15:44:53 UTC records the 109-second standalone result and the standalone SHA-256 above together. That local log is now published as verification/pinned-original-109s.json. The 117-second record describes the historical rebuilt file.

The official result is available at https://github.com/OpenRSI-Foundation/physics-commons/issues/156#issuecomment-7385221135 .
The fresh byte-pinned local replay on 5 December 2026 accepted both targets at L4 with score 2. The measured wrapper wall time was 282.64903420000337 seconds, within its configured 480-second deadline. Lean was 4.35.0, and the runner was CPython 3.10.12 in Ubuntu 22.04 under WSL2 on Intel Core i9-13900H. The wrapper copied the official verifier package into a fresh temporary directory. See verification/pinned-exact-replay/replay.json, check_output.txt and reward.json.

The equivalent wrapper command after the hash-checked extraction above is

~~~sh
PC_SUBMISSION="$(pwd)/reviewed-submission" PC_VERIFIER_LOGS="$(mktemp -d)" python3 -I "$TASK/tests/run_check.py"
~~~

This replay used the unmodified official comparator.

## Historical reconstruction

Historical source commit 1835010e14fa9b177653107691a1e057977e5827 contains nine proof modules and build_solution.py. Using those files and the registered Challenge.lean reproduces the historical SHA-256 e10779594ea9e822c52d352e16f879a3cb94713060a0a37827192c8140dbb3b9. This was reproduced again on 5 December 2026.

A separate checkout prevents overwriting the reviewed standalone file.

~~~sh
git worktree add --detach ../pc42-historical 1835010e14fa9b177653107691a1e057977e5827
python3 ../pc42-historical/build_solution.py "$TASK/tests/verifier/lean/Challenge.lean" ../pc42-historical/rebuilt-Solution.lean
printf '%s  %s
' 'e10779594ea9e822c52d352e16f879a3cb94713060a0a37827192c8140dbb3b9' '../pc42-historical/rebuilt-Solution.lean' | sha256sum --check
~~~

issue-body.md and submit.md are historical submission templates and are labeled accordingly. The reviewed source artifact is the pinned standalone file identified above. Documentation additions preserve that file's bytes.
