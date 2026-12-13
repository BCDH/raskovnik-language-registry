# Repository guidance

For Raskovnik, start with [Workspace Git review](#workspace-git-review) and report pending work.

`registry/registry.xml` is the sole editable language-data authority. Edit TEI directly, preserving style, stable IDs, display nesting, source links, and reviewed distinctions. Do not regenerate it from the retired bootstrap or edit distribution files.

Run `make check` and `make package`. Normal builds are offline. Keep the Lex-0 development schema and IANA/ISO data pinned in `registry/standards-lock.json`; standards refreshes require explicit review and updated provenance/checksums. Never silently change exact identities or erase reviewed exclusions.

The registry is public and count-free. It does not own dictionary evidence, forms, counts, coverage results, or authorization. Do not import private conversion statistics.

Local development eXist-db installations must not install or enable the Algolia indexing plugin. Before local registry/backend installation or native reindexing, confirm that legacy Algolia module declarations, startup dependencies, and runtime plugin JARs have been removed. Do not invoke local Algolia synchronization or plugin smoke tests, and do not require local plugin status checks. After confirming plugin absence, use `RASKOVNIK_SKIP_ALGOLIA_VERIFICATION=1` for local backend install and verification commands. Staging and production retain their plugin installation, indexing, and verification requirements.

Commit the TEI master, focused validation/packaging code, schemas, small standards tables, tests, and durable documentation. Do not commit `dist/`, `target/`, XARs, review exports, or bulk upstream datasets. Bootstrap history is preserved at commit `2f63dc0`.

The XAR contains only registry.xml, manifest.xml, post-install.xq, and generated descriptors. It installs at `/db/apps/raskovnik-data/metadata/languages`. Backend release sets own deployment, verification, rollback, and cache clearing. Manifest format 4 uses language-tag coverage; never restore dictionary-hash compatibility pins or copy generated registry data into the backend.

Do not print credentials or publish/deploy without authorization. Keep Markdown paragraphs and list items on one physical source line.

## Dependency and security maintenance

At the start of Raskovnik work, check the latest [workspace maintenance queue](https://github.com/ttasovac/dotfiles/issues?q=is%3Aissue+%22Raskovnik+workspace+maintenance%22) alongside the Git review. Surface urgent findings and anything that affects the current task. If the evidence is missing, stale, or inaccessible, say so. Routine unrelated work can continue.

Before publishing or promoting an affected component, verify fresh evidence for the exact artifact and target environment. Record the observed version, advisory or support status, applicability, compatible fix or mitigation, and owner. Include inherited findings. Do not publish or promote with missing required evidence or unresolved applicable high or critical findings without the maintainer's explicit acceptance for the exact candidate and environment. Divergence from a supported release requires a separate compatibility decision. Alerting and update PRs do not authorize a merge, release, upgrade, or deployment.

Track Python, Maven, and build-plugin dependencies, including dependencies used only during packaging. Treat reviewed Lex-0 and IANA/ISO snapshots as a separate standards refresh, not as package security upgrades. Keep normal validation and packaging offline, preserve provenance and checksums, and coordinate schema acceptance with the backend. Run `make check` and `make package` on an isolated copy for tooling and standards updates.

## Workspace Git review

On starting or resuming Raskovnik work, review all repos in `dotfiles/code/workspaces/raskovnik-fullstack.code-workspace` yourself, regardless of task scope. A clean tree or synced upstream cannot prove integration.

1. Read each target’s `AGENTS.md` before editing. Run `git status --short --branch`, `git worktree list` and `git branch --verbose --verbose --no-abbrev` in each repo. Check staged, unstaged and untracked files in every worktree. Preserve user work.
2. Fetch every remote. Match live heads and open PRs against `git for-each-ref refs/heads refs/remotes`. Include forks, historical and release branches, local branches without upstreams and detached worktree tips. Separate stale refs from live branches. Disclose cached results and access gaps.
3. Compare each local branch with its upstream or published counterpart for ahead/behind. Independently compare **every** tip with the fetched integration target, even when tracking is current. Use `origin/master` except frontend `origin/dev` and registry `origin/main`. Also check PR bases and frontend promotion ancestry from master through stage to dev.
4. Account for every tip by name and SHA. Group identical tips per target. Run `git merge-base --is-ancestor <tip> <target>` and check the reverse for fast-forward eligibility. For divergent or ahead tips use `git log --left-right --cherry-mark --oneline <target>...<tip>` and inspect diffs, including moved files and squash merges. Verify content before declaring work superseded. Distinguish ancestry, equivalent changes, unique work, documented deferrals and unknowns. Never dismiss a branch based on its age or name.
5. **Report before editing, branching or releasing.** Reconcile results with the inventory. Report repo and tip counts, gaps and unresolved work. For unmerged or unverified work, including unrelated findings, give repo, source SHA and branch, target, missing changes and recommended action. Explain divergence. Group routine PRs and unchanged alerts. Always flag new or changed findings. Recommend focused commits, pushes, fast-forward pulls or integration as appropriate. Check CI and deployment triggers and follow repo policy. Review alone never authorizes integration, pushes, deletion or deployment.
6. At handoff and before releases, recheck affected repos and dependencies. Check which commits each tag or artifact contains. Verify new commits against local and remote targets, including branches you created. State separately what is uncommitted, committed, pushed, integrated or outstanding. Flag unfinished integration even after a successful commit or push. Keep unknowns visible.
