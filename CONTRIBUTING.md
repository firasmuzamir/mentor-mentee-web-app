## Commit Guideline
Commit messages should start with the type of commit like so
- feat: a new feature
- fix: a bug fix
- doc: improving documentation
- ref: refactoring

Leave a comment on any relevant issues, linking the commit, so we can see progress being made on issues.

### Branching
Using branches and merge requests is preferable to pushing directly into `master`. It encourages higher code quality and also allows cleaning up of the commit history because these branches aren't protected.

#### Some helpful commands when working with branches:
- `git branch` (lists all available branches and has an asterisk for your current branch)
```
* your-current-branch
  another-branch
  master
  my-other-branch
```
- `git status` (will tell you which branch you are on as well as how many commits ahead and behind you are)
```
On branch your-current-branch
Your branch is up to date with 'origin/your-current-branch'.
```
- `git switch <branch-name>` (switches to a new branch, the `-c` flag will create a new branch)
- `git log` (shows commit history, including where your remote head and master head are)

```
commit db08429c49c781a53f4b043e0c6aceb72e3b447c (HEAD -> your-current-branch, origin/your-current-branch)
Author: Benjamin Ford <brford1@sheffield.ac.uk>
Date:   Sat Mar 15 11:43:26 2025 +0000

    Commit Message

commit c59b4706c9ebf75346a74379370b928c46e9278a (origin/master, origin/HEAD)
```

#### Adding new features as merge requests
In order to create a new change as a merge request, follow these steps:

1) Checkout the latest version of `master` by first stashing or commiting any changes you have, and then running `git fetch`, followed by `git checkout origin/master`
2) Create a new branch with `git switch -c <your-branch-name>`
3) Make any changes you want, and when you're ready to push, run `git push --set-upstream origin <your-branch-name>`
    > Note: You only need this the first time you push, any subsequent pushes can just be done via `git push`
4) Head over to GitLab and you should see an option to `create merge request`, if not on the dashboard, in the merge request tab
5) Here you can add any comments other people might need to know, and request a review from another team member
6) It is best practice to have an approving review and pass CI before merging a request
7) In order to pass the rubocop CI job, you need to run `rubocop -a` locally (don't confuse this with `rubocop -A` as this can cause more extreme changes)
8) If your branch gets out of date with `master`, e.g. other commits are added there after you had branched off, run `git fetch`, followed by `git rebase -i origin/master`, and you may have merge conflicts
    > Note: This does a similar job to `git pull`, but creates a cleaner commit history, you can also always ask Ben for help if you get stuck.
    > You may also need to use `git push --force-with-lease` (***NEVER*** use `--force`) if you had merge conflicts since rebase tehcnically rewrites the commit history, so git interprets them as different commits than the ones in GitLab, even though they may be the same. This can be slightly scary and `--force-with-lease` should be used with caution, so feel free to ask for help.
9) Merge your branch and you have successfully completed a feature! (you can then delete your branch locally if you like)
