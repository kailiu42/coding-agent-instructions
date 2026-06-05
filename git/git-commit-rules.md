---
title: git commit rules
version: 1.0.0
keywords: git
---

# Git commit rules

## Summary

Git commit should follow below rules:

- Each commit should be small, specifically focus on a single topic. Don't combine several unrelated changes into one commit.

- Each commit should compile without problem, pass all tests, and able to start. This is key for later git bisecting.

- Commit messages should be written in plain English. Refer to [Conventional Commits standard](./conventionalcommits-1.0.0.md) for commit message rules.

- The commit subject should clearly tells what change is made. Don't just write a commit subject, always include a commit message body which explains why this changes is made.

- `git commit` command should be invoked with the `-s` parameter to add the "Signed-off-by" footer. It may be referred as the SoB footer or header.

- Commit messages should have line breaks on the 78th char.

## Commit Message Validation

Before every `git commit`, write the full commit message to a temporary file and validate it with the sibling script `scripts/check-commit-message.sh`, resolved relative to this instruction file (`.instructions/git/git-commit-rules.md` in each project).

```bash
COMMIT_RULE_FILE=".instructions/git/git-commit-rules.md"
COMMIT_RULE_DIR="$(cd "$(dirname "$COMMIT_RULE_FILE")" && pwd -P)"
CHECK_COMMIT_MESSAGE_SH="$COMMIT_RULE_DIR/scripts/check-commit-message.sh"

COMMIT_MSG_FILE="$(mktemp "${TMPDIR:-/tmp}/agents-commit-msg.XXXXXX")"
# The agent MUST NOT run git commit if this command exits non-zero.
"$CHECK_COMMIT_MESSAGE_SH" "$COMMIT_MSG_FILE"

# Commits MUST be created with git commit -s -F /tmp/agents-commit-msg-xxxxxx, not with long inline -m bodies.
git commit -s -F "$COMMIT_MSG_FILE"

# After committing, the agent MUST run:
POST_COMMIT_MSG_FILE="$(mktemp "${TMPDIR:-/tmp}/agents-post-commit-msg.XXXXXX")"
git log -1 --pretty=%B > "$POST_COMMIT_MSG_FILE"
# to verify that the message has a Signed-off-by footer and no line exceeds 78 characters.
"$CHECK_COMMIT_MESSAGE_SH" --require-signoff "$POST_COMMIT_MSG_FILE"
```

