# Ship

A branch or pull request taken to merged. The request to ship is the user's go-ahead to merge.

1. **Push** the work not yet on the remote: commit the files that belong to the change, asking when it's unclear which do, and push them to the branch.
2. **Get the pull request**: the one the user named, or the branch's (`gh pr view --json number,url,state,isDraft`).
   - None: open it with pr-open, against the default branch.
   - Merged, with newer commits on the branch: ship those as a new pull request from the updated base. Merged with nothing newer: report it with the link and stop.
   - Closed: ask before reopening it.
3. **See it through** with pr-babysit, carrying the user's ask to merge: it marks a draft ready, keeps the automated reviewers reviewing until a round comes back clean, and merges once its check holds. A conflict with the base goes to resolve-merge-conflicts, merging the base in.

**Reply:** pr-babysit's final report: the link, how it merged, and what changed on the way.
