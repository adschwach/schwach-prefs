## Git Cheatsheet

### Force overwrite of local branch with remote version ([source](https://stackoverflow.com/questions/1125968/how-do-i-force-git-pull-to-overwrite-local-files))
Useful if local has diverged from remote, but local changes can or should be discarded in favor of the authorative version from remote.
```sh
# If necessary, fetch all changes to ensure local tracking is up to date
git fetch --all

# If desired, take backup branch
git checkout -b backup/master

# Finally, use reset to override local branch with remote
git reset --hard origin/master # Specific example for master branch

# Generic example where the ${branch_name} variable contains the target branch name
branch_name="another-branch-name"
git reset --hard origin/${branch_name}
```
