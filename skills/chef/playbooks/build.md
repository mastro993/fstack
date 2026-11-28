# Build

An issue or a described change built on its own branch, reviewed, and opened as a pull request.

1. **Build** it on a branch from the up-to-date default branch.
   - An issue: implement-issue. Any status other than `DONE` holds the playbook at this step until the user answers.
   - A described change: implement, with behavior changes test-first, committed on a branch named the repo's way.
2. **Sweep** the comments the branch added with comment-sweep.
3. **Review** the branch with code-review. When it reports findings, receiving-code-review judges them, implement fixes the accepted ones in fix-queue order with one commit per entry, and the needs-human and clarify items go to the user before the pull request opens.
4. **Open** the pull request with pr-open, naming the issue when there is one.
5. **Stop** at the open pull request. When the user asked for a merge as well, continue with [ship.md](ship.md) from step 3.

**Reply:** the pull request link and title, the branch, what the review found and what got fixed, and what is left to the user, such as manual checks or a draft to mark ready.
