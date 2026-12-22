# dev-environment

My development environment, in three parts:

- **Dotfiles** (`dotfiles/`, applied by `install.sh`): shell prompt with the Git branch,
  a few aliases, mise activation, the `dc` helper, and vim settings with mouse support and a
  command cheat sheet. The same on my machine and inside every dev container.
- **Agent skills** (`skills/`, linked by `install.sh`): short guides that coding agents load when a
  task calls for one. They follow the open [Agent Skills](https://agentskills.io) format, so they
  aren't tied to one agent or model.
- **Dev container base image** (`devcontainer-base/`): Ubuntu with the AWS CLI,
  [mise](https://mise.jdx.dev) and [pre-commit](https://pre-commit.com), for amd64 and arm64, published as
  `ghcr.io/amcaughan-personal/devcontainer-base`. Each repo's `.devcontainer/` starts from it
  (pinned by digest) and installs its own tool versions from `.tool-versions`.

## Using the dotfiles

On a machine: `git clone https://github.com/amcaughan-personal/dev-environment && dev-environment/install.sh`.

In dev containers, both tools apply them automatically:

- **VS Code** user settings:
  ```json
  "dotfiles.repository": "amcaughan-personal/dev-environment",
  "dotfiles.installCommand": "install.sh"
  ```
- **Terminal:** `dc` passes `--dotfiles-repository` to the devcontainer CLI.

Keep machine-specific settings (SSH keys, local paths) in that machine's `~/.bashrc`, and
nothing secret or personal in this repo: it's public.

## The skills

| Skill | For |
|---|---|
| [`ship-pr`](skills/ship-pr/SKILL.md) | Taking a change from branch to merge |
| [`apply-terraform`](skills/apply-terraform/SKILL.md) | Planning, reviewing and applying infrastructure changes |
| [`update-dependencies`](skills/update-dependencies/SKILL.md) | Updating dependencies, or clearing a backlog of update PRs |
| [`fresh-eyes`](skills/fresh-eyes/SKILL.md) | An honest, independent assessment |
| [`explain-repo`](skills/explain-repo/SKILL.md) | Learning a codebase from its core outwards |
| [`determine-ci-permissions`](skills/determine-ci-permissions/SKILL.md) | Least-privilege CI roles, worked out up front |
| [`determine-conventions`](skills/determine-conventions/SKILL.md) | Reusing what a codebase already has |
| [`streamline-repo`](skills/streamline-repo/SKILL.md) | Improving a codebase's structure where it's making work harder |

`install.sh` links them into `~/.agents/skills`, which most agents read, and `~/.claude/skills` for
Claude Code. Edits take effect through the links; run it again after adding or renaming one. Skills
that only make sense in one project belong in that project's repo.

## The base image

[`devcontainer-base.yml`](.github/workflows/devcontainer-base.yml) builds it for amd64 and
arm64 on every PR, and publishes it on merge to main (`:latest` and `:<commit>`). The
package is public, so anyone opening the repos can use it; that needs the org setting
*Packages → Package creation → Public*, which the GitHub Terraform provider can't manage. Repos pin
`:latest@sha256:…`; their Dependabot proposes the new digest. Every download in the
Dockerfile is checked against a SHA-256 recorded with its version.
