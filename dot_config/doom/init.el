;;; init.el -*- lexical-binding: t; -*-
;; Doom modules. Run doom sync after editing this file.

(doom! :completion
       (corfu +orderless)               ; completion
       vertico                          ; search files, commands and text

       :ui
       doom
       dashboard
       hl-todo
       indent-guides                    ; indentation lines
       modeline
       ophints
       (popup +defaults)
       (smooth-scroll +interpolate)     ; smooth scrolling (GUI only)
       tabs                             ; tab bar at the top
       treemacs                         ; file tree: SPC e
       (vc-gutter +pretty)
       vi-tilde-fringe
       workspaces

       :editor
       (evil +everywhere)               ; Vim keys
       file-templates
       fold
       (format +onsave)                 ; format on save
       snippets

       :emacs
       dired
       electric
       undo
       vc

       :term
       vterm                            ; bottom terminal: Alt+h or SPC o t

       :checkers
       syntax

       :tools
       docker
       editorconfig                     ; honor .editorconfig
       (eval +overlay)
       lookup
       lsp
       magit                            ; git: SPC g g
       tree-sitter

       :os
       (:if (featurep :system 'macos) macos)

       :lang
       emacs-lisp
       (javascript +lsp +tree-sitter)   ; JS, TS, JSX and TSX
       (graphql +tree-sitter)
       (json +lsp +tree-sitter)
       (lua +tree-sitter)
       markdown
       org
       sh
       (web +lsp +tree-sitter)          ; HTML and CSS
       (yaml +lsp +tree-sitter)

       :config
       (default +bindings +smartparens))
