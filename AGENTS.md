# Repository guidance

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

When working in the `raskovnik-fullstack` workspace, use `dotfiles/code/workspaces/raskovnik-fullstack.code-workspace` as the source of truth for workspace membership. It currently lists `raskovnik-dictionaries`, `raskovnik-backend`, `raskovnik-frontend`, `dotfiles`, `exist-algolia-index`, and `raskovnik-language-registry`.

- At the start of Raskovnik work and when resuming it, run `git status --short --branch`, `git worktree list`, and `git branch --verbose --verbose --no-abbrev` in each workspace repo. Check staged, unstaged, and untracked changes, branch upstreams and ahead/behind counts, and status in relevant linked worktrees. Read the target repo’s `AGENTS.md` before editing. Treat existing worktrees and changes as user-owned.
- Fetch the appropriate remotes in repos relevant to the task before drawing conclusions about what needs to be pulled, pushed, or integrated. Compare with the intended base and upstream, which may be different branches. If a fetch is unavailable, state that the comparison uses cached refs. A branch without an upstream can still have a published counterpart.
- Before implementing a fix, opening a branch, or assembling a release, review relevant local and remote topic and release branches, linked worktrees, and open PRs where applicable. Use `git merge-base --is-ancestor` for ancestry and `git log --left-right --cherry-mark --oneline <target>...<topic>` for equivalent patches with different commit IDs. Check the actual diff when the history is unclear.
- Surface pending work early. Name the repo, source and target branches, relevant commits, and recommended action. Suggest a focused commit for ready local edits, a push for reviewed local-only commits, or a fast-forward pull for a clean behind-only branch. Recommend integrating relevant topic work by fast-forward when ancestry and local policy allow. For divergence, explain what each side contains and propose the repo’s approved integration method. Check whether a push triggers CI or deployment. Follow the repo’s own branch policy and existing user authorization for Git operations.
- Before releasing and at handoff, recheck affected repos and dependencies. Verify which commits the tag or artifact contains and whether the intended refs are present remotely. Report which relevant work is committed, pushed, or integrated, and what is still pending.
