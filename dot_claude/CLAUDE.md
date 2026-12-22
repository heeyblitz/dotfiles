# Global preferences

- Reply to me in Spanish.
- Write all documentation and comments in English, always. This includes config files, docstrings, READMEs, UI labels in configs and this file. Code, names and commits are in English too.
- Each repo's rules (CLAUDE.md, ESLint, Prettier) take precedence over this file, except for the English rule above.

## Usual stack

- Mobile: React Native and Expo with TypeScript.
- Web: Next.js with TypeScript.
- Backend: SST on AWS.
- Editor: Emacs (Doom, with Vim keys). Terminal: zsh and tmux.

## Before installing or running anything

- Use the package manager from the `packageManager` field or the lockfile. Don't mix them or create a second lockfile.
- Check the Node version in `.nvmrc`, `.tool-versions` and `engines`. If they disagree, tell me.
- Don't add dependencies without asking me.

## When editing

- Change only what is needed. Don't reformat whole files or lines unrelated to the task.
- Follow the patterns already in the repo.
- Don't use `any`, `@ts-ignore` or `eslint-disable` to hide an error without explaining why.

## When finishing

- Run lint, typecheck and tests for what changed, if the repo has them.
- Read a script before running it: some `lint` scripts include `--fix` and modify the whole repo.
- Tell me what you verified and what you didn't.

## Security

- Don't show values from `.env` files, tokens or credentials.
- Don't deploy or use the stage or prod AWS profiles unless I ask for it at that moment.
- Don't commit or push unless I ask.
