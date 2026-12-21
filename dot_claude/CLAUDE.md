# Preferencias globales

- Responde en español. Código, nombres y commits en inglés, salvo que el repo use otra cosa.
- Las reglas de cada repo (CLAUDE.md, ESLint, Prettier) tienen prioridad sobre este archivo.

## Stack habitual

- Mobile: React Native y Expo con TypeScript.
- Web: Next.js con TypeScript.
- Backend: SST en AWS.
- Editor: Emacs (Doom, con teclas de Vim). Terminal: zsh y tmux.

## Antes de instalar o correr algo

- Usa el package manager del campo `packageManager` o del lockfile. No los mezcles ni crees un segundo lockfile.
- Revisa la versión de Node en `.nvmrc`, `.tool-versions` y `engines`. Si se contradicen, avísame.
- No agregues dependencias sin preguntarme.

## Al editar

- Cambia solo lo necesario. No reformatees archivos completos ni líneas ajenas a la tarea.
- Sigue los patrones que ya existen en el repo.
- No uses `any`, `@ts-ignore` ni `eslint-disable` para tapar un error sin explicarme por qué.

## Al terminar

- Corre lint, typecheck y tests de lo que cambiaste, si el repo los tiene.
- Lee el script antes de correrlo: algunos `lint` incluyen `--fix` y modifican todo el repo.
- Dime qué verificaste y qué no.

## Seguridad

- No muestres valores de archivos `.env`, tokens ni credenciales.
- No hagas deploy, ni uses perfiles AWS de stage o prod, sin que lo pida en ese momento.
- No hagas commit ni push sin que lo pida.
