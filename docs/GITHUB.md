# GitHub account for this private repository

This repository is owned by `aarushi-dubey7`. GitHub CLI authentication controls which account can clone or push it; Git commit name and email are separate metadata. Switching GitHub CLI accounts does not sign Codex in or out.

On a new computer, install [GitHub CLI](https://cli.github.com/) and sign in to the `aarushi-dubey7` account if it is not already present:

```bash
gh auth login --hostname github.com --git-protocol https --web
gh auth switch --hostname github.com --user aarushi-dubey7
gh api user --jq .login
gh repo clone aarushi-dubey7/SO-ARM-101
cd SO-ARM-101
```

The verification command must print `aarushi-dubey7` before a clone or push. GitHub may ask you to complete browser sign-in. Do not store tokens or passwords in this repository.

If you make future commits and want GitHub to associate them with Aarushi's account, set identity in **this repository only**, then verify it before committing:

```bash
git config --local user.name "Aarushi Dubey"
git config --local user.email "169103018+aarushi-dubey7@users.noreply.github.com"
git var GIT_AUTHOR_IDENT
git var GIT_COMMITTER_IDENT
```

Before pushing, confirm `gh api user --jq .login` again. This Mac used GitHub CLI as the HTTPS credential helper; an SSH remote or another credential helper may use a different account. The initial portable setup was committed as `cb7a7db` and pushed using `aarushi-dubey7`. The previously active GitHub CLI account on this Mac was restored after publishing, so switch to `aarushi-dubey7` again for future pushes.
