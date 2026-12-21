;;; init.el -*- lexical-binding: t; -*-
;; Módulos de Doom. Después de editar este archivo: doom sync

(doom! :completion
       (corfu +orderless)               ; autocompletado
       vertico                          ; buscador de archivos, comandos, texto

       :ui
       doom
       dashboard
       hl-todo
       modeline
       ophints
       (popup +defaults)
       treemacs                         ; árbol de archivos: SPC o p
       (vc-gutter +pretty)
       vi-tilde-fringe
       workspaces

       :editor
       (evil +everywhere)               ; teclas de Vim
       file-templates
       fold
       (format +onsave)                 ; formatea al guardar
       snippets

       :emacs
       dired
       electric
       undo
       vc

       :term
       vterm                            ; terminal: SPC o t

       :checkers
       syntax

       :tools
       docker
       editorconfig                     ; respeta .editorconfig
       (eval +overlay)
       lookup
       lsp
       magit                            ; git: SPC g g
       tree-sitter

       :os
       (:if (featurep :system 'macos) macos)

       :lang
       emacs-lisp
       (javascript +lsp +tree-sitter)   ; JS, TS, JSX y TSX
       (graphql +tree-sitter)
       (json +lsp +tree-sitter)
       (lua +tree-sitter)
       markdown
       org
       sh
       (web +lsp +tree-sitter)          ; HTML y CSS
       (yaml +lsp +tree-sitter)

       :config
       (default +bindings +smartparens))
