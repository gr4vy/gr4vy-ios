# Releasing gr4vy-ios

A release is a git tag and a GitHub release. Swift Package Manager installs
from the tag. CocoaPods trunk is read-only since December 2026, so new
versions don't go to CocoaPods.

1. Bump the version on a branch:

   ```sh
   ./update_version.sh 2.11.2
   ```

   This updates `VERSION`, `gr4vy-ios.podspec` and the install example in
   `README.md`, and starts a `2.11.2` section in `CHANGELOG.md`.

   Then write the 2.11.2 entries in `CHANGELOG.md`, under `Breaking changes`,
   `Added`, `Changed` or `Fixed`. The release stops without them, and they
   become the release notes.

2. Open a pull request and merge it when CI passes.

3. CI on `main` starts the `Release` workflow. It checks the version and the
   changelog, waits for approval in the `release-manual` environment, and posts a request in
   #sdk-updates.

4. Approve the run. The gr4vy-sdk-release App tags the merge commit and
   publishes the GitHub release, with the version's `CHANGELOG.md`
   section as its notes and the merged PRs folded below. The result goes to
   #sdk-updates.

A merge that doesn't change `VERSION` doesn't release. To retry a failed
release, run the `Release` workflow on `main` from the Actions tab.

Only the gr4vy-sdk-release App can create tags. A tag ruleset enforces this.
The App needs **Contents** and **Workflows** read and write: GitHub refuses a
new tag whose workflow files differ from `main`'s without the second, which
happens when a workflow change merges while a release waits for approval.
