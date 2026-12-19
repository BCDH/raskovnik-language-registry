# Repository guidance

For Raskovnik, start with [Workspace Git review](#workspace-git-review) and report pending work.

For routine work on this exact origin, follow the Raskovnik dev integration policy in the personal Codex instructions. Use git and gh directly. Promotion, publication and deployment require separate authorization.

`registry/registry.xml` is the sole editable language-data authority. Edit TEI directly, preserving style, stable IDs, display nesting, source links, and reviewed distinctions. Do not regenerate it from the retired bootstrap or edit distribution files.

Run `make check` and `make package`. Normal builds are offline. Keep the Lex-0 development schema and IANA/ISO data pinned in `registry/standards-lock.json`; standards refreshes require explicit review and updated provenance/checksums. Never silently change exact identities or erase reviewed exclusions.

The registry is public and count-free. It does not own dictionary evidence, forms, counts, coverage results, or authorization. Do not import private conversion statistics.

Local development eXist-db installations must not install or enable the Algolia indexing plugin. Before local registry/backend installation or native reindexing, confirm that legacy Algolia module declarations, startup dependencies, and runtime plugin JARs have been removed. Do not invoke local Algolia synchronization or plugin smoke tests, and do not require local plugin status checks. After confirming plugin absence, use `RASKOVNIK_SKIP_ALGOLIA_VERIFICATION=1` for local backend install and verification commands. Staging and production retain their plugin installation, indexing, and verification requirements.

Commit the TEI master, focused validation/packaging code, schemas, small standards tables, tests, and durable documentation. Do not commit `dist/`, `target/`, XARs, review exports, or bulk upstream datasets. Bootstrap history is preserved at commit `2f63dc0`.

The XAR contains only registry.xml, manifest.xml, post-install.xq, and generated descriptors. It installs at `/db/apps/raskovnik-data/metadata/languages`. Backend release sets own deployment, verification, rollback, and cache clearing. Manifest format 4 uses language-tag coverage; never restore dictionary-hash compatibility pins or copy generated registry data into the backend.

Do not print credentials or publish/deploy without authorization. Keep Markdown paragraphs and list items on one physical source line.

## Dependency and security maintenance

At the start of Raskovnik work, check the latest [workspace maintenance queue](https://github.com/ttasovac/dotfiles/issues?q=is%3Aissue+%22Raskovnik+workspace+maintenance%22) alongside the Git review. Use the authenticated GitHub CLI directly and skip the GitHub connector for this check.

```sh
gh issue list --repo ttasovac/dotfiles --state all --search '"Raskovnik workspace maintenance" in:title sort:updated-desc' --limit 1 --json number,title,updatedAt,state,body,url
```

Surface urgent findings and anything that affects the current task. Report an access problem only if `gh` fails to access the queue. Flag missing or stale evidence, including an empty search result. Routine unrelated work can continue.

Before publishing or promoting an affected component, verify fresh evidence for the exact artifact and target environment. Record the observed version, advisory or support status, applicability, compatible fix or mitigation, and owner. Include inherited findings. Do not publish or promote with missing required evidence or unresolved applicable high or critical findings without the maintainer's explicit acceptance for the exact candidate and environment. Divergence from a supported release requires a separate compatibility decision. Alerting and update PRs do not authorize a merge, release, upgrade, or deployment.

Track Python, Maven, and build-plugin dependencies, including dependencies used only during packaging. Treat reviewed Lex-0 and IANA/ISO snapshots as a separate standards refresh, not as package security upgrades. Keep normal validation and packaging offline, preserve provenance and checksums, and coordinate schema acceptance with the backend. Run `make check` and `make package` on an isolated copy for tooling and standards updates.

## Integration and CI efficiency

Identify the target, CI triggers, required checks and deployment effects before pushing. Assemble related changes in focused commits locally. Run inexpensive checks first and avoid intermediate pushes that repeat expensive validation. Reuse an existing PR when suitable. Keep unrelated work, urgent fixes and independently deployable changes separate.

Review changes independently. Reuse evidence only within its tested revision, base, environment and scope. Diagnose shared failures once. Use one PR per coherent batch where PRs apply. Run the full applicable suite on the combined candidate and retain required post-merge checks. Confirm the head and target before merging. Verify integration and recheck source tips before closing superseded PRs. Record validation runs, deferrals and what would unblock them. Preserve all authorization, release and deployment gates.

### Routine dependency updates

Start from the current integration branch. Prefer grouped patch and minor updates within each ecosystem. Review direct and transitive lockfile changes, including hidden major upgrades, and confirm actual test coverage. Test updates with their prerequisites in isolation where practical. Compatible updates across ecosystems may share validation after individual review, including separately assessed majors. Keep security fixes distinct from routine updates in tracking and commits. Separate any changes that require independent validation or rollback.

Target `dev`. Promote by authorized fast-forward to `main` and require successful full validation there before publishing. Run the offline checks above and inspect the packaged XAR and manifest. Keep standards refreshes separate. CI runs on PRs, pushes to `dev` and `main`, and tags. Use manual dispatch for a standalone branch check.

On ordinary pushes and PRs to `dev`, [the CI classifier](scripts/ci_scope.py) selects lightweight validation only for regular Markdown files in its root guide list or under `docs/`. Mixed changes, uncertain comparisons and release or hotfix PRs run full validation. The registry references `docs/geography-coverage-plan.md`, so changes there always run full validation. Tags and manual runs always use the full suite. Run `python3 -B scripts/test_ci_scope.py` to test the selection rules.

## Branches first

For Raskovnik work, use a topic branch in the primary checkout listed in the workspace. This includes routine development, maintenance, dependency updates and experiments. Preserve unfinished branches and local edits. Never automatically stash, reset or discard work to switch branches.

Use a temporary linked worktree only when a task needs simultaneous checkouts, incompatible build environments or isolation to protect existing changes. Before creating it, announce the reason, branch or detached commit, exact path and expected lifetime. Advance notice is sufficient under this policy. Use `~/Development/ttasovac/.worktrees/<repository>/<task>/`.

At task completion, remove every temporary worktree you created after verifying preservation. Check for active use, locks, Git operations, staged and unstaged changes, untracked files and valuable ignored files. Confirm that all work to keep, including detached commits and any unique commits in the worktree reflog, is preserved on retained branches or in a verified backup.

Run `git worktree remove` without force from the primary checkout. Verify the remaining checkouts with `git worktree list` and confirm that the branches are intact. If work is unfinished or safe removal is blocked, report the path, branch or commit, reason and remaining cleanup at handoff. Flag unexpected or abandoned worktrees during workspace review. Branch deletion requires separate authorization except for routine cleanup explicitly permitted by the global Git branch lifecycle policy. Preserve permanent branches, active worktrees, backups and any unverified work.

## Temporary artifact cleanup

Keep temporary files in a dedicated task subdirectory of the repository’s ignored build directory, such as `.build/<task>/` or `target/<task>/`. Verify that Git ignores the path. If no suitable directory exists, use a dedicated local scratch directory and report its location.

Before closing the task, verify that all work worth keeping is preserved. Remove the temporary files you created for this task, including comparison scripts, intermediate XML, test fixtures, diagnostic logs and superseded reports. Never clear an entire build directory or delete pre-existing or unrelated files. Preserve standard build outputs and caches according to repository conventions.

Keep recovery bundles until the work they protect is safely integrated or explicitly discarded. Keep reports needed for pending decisions until those decisions are resolved. At handoff, list any retained task artifacts, their locations and why they are still needed.

## Workspace Git review

At every Raskovnik start or resume, run `infra local branches:review --json` once for the six checkouts. From any shell use `python3 -B "$HOME/Development/ttasovac/dotfiles/scripts/maintenance/branches.py" review --json`. Read `summary` and use `inventory` for the full branch report. Review the evidence yourself. A complete run covers the mechanical checks below, so avoid repeating them. Read target instructions, inspect pending work and verify ambiguous histories, release roles and required checks separately.

If the command fails, reports gaps or is unavailable, perform the missing checks manually. For GitHub queries explicitly select the repository belonging to each remote. Report cached or unavailable evidence. The report never authorizes cleanup. Recheck affected repositories at handoff and before release.

1. Read target `AGENTS.md` files before editing. Run `git status --short --branch`, `git worktree list` and `git branch --verbose --verbose --no-abbrev` per repo. Inspect staged, unstaged and untracked files in all worktrees. Preserve user work.
2. Fetch all remotes. Match live heads and open PRs to `git for-each-ref refs/heads refs/remotes`. List each local and remote branch by repo, remote, name and SHA, including branches without upstreams, historical and release branches. Separate stale refs, symbolic HEADs and detached worktrees. Disclose cached data and gaps.
3. Check each local branch against its upstream or published counterpart separately from integration. Compare every tip to the workspace integration target, PR bases and its remote’s default branch. The target is origin/dev after each cutover. Verify release → dev ancestry, with release → stage → dev for frontend. Use the actual protected release branch (main, or master pending its coordinated rename).
4. Test `git merge-base --is-ancestor <tip> <target>` both ways. For outstanding work use `git log --left-right --cherry-mark --oneline <target>...<tip>` and inspect diffs, moves and squash merges. Distinguish ancestry, equivalent patches, unique work, deferrals and unknowns.
5. **Track cleanup separately.** Identical SHAs can share analysis. Keep every name. Classify each branch for retention, review or cleanup, including merged branches and duplicates of a remote default. Before recommending removal check default status, protection, PRs, worktrees and deployment roles. Age or ancestry alone never warrants deletion.
6. **Report before editing, branching or releasing and at handoff.** Require exact coverage by branch name. Compare the inventory and report as sets and fill any gaps. Count repos, branch names and distinct tips separately. Report gaps and pending work regardless of scope. Give repo, branch, SHA, target, reason and action. Explain divergence. Group routine PRs. Name every pending cleanup candidate even when unchanged or identical to the integration branch. Carry forward prior alerts until verified resolved or explicitly deferred. Highlight new or changed findings.
7. Recheck affected repos and dependencies at handoff and before releases. Verify tag and artifact contents and local and remote containment. Distinguish uncommitted, committed, pushed and integrated work, including branches you created. Flag unfinished integration. Recommend commits, pushes, fast-forward pulls or integration per policy. Check CI and deployment triggers. Review grants no permission to merge, push, delete or deploy.
