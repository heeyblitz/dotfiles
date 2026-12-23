;;; config.el -*- lexical-binding: t; -*-

;;; Appearance (from bashbunni: Catppuccin Mocha with transparency)
(setq catppuccin-flavor 'mocha
      doom-theme 'catppuccin
      doom-font (font-spec :family "Terminess Nerd Font" :size 17 :weight 'medium)
      doom-variable-pitch-font (font-spec :family "Terminess Nerd Font" :size 17)
      display-line-numbers-type t)
(add-to-list 'default-frame-alist '(alpha . (85 . 85)))

;;; General
(setq org-directory "~/org/"
      vterm-always-compile-module t)

;; 2 spaces by default; the project's .editorconfig takes precedence
(setq-default tab-width 2)
(setq js-indent-level 2
      typescript-ts-mode-indent-offset 2
      css-indent-offset 2)

;;; Format on save
;; Biome if the project uses it, otherwise Prettier. No config, no formatting.
(defun +my/project-has-p (&rest files)
  "Return the closest parent directory containing any of FILES."
  (locate-dominating-file
   default-directory
   (lambda (dir) (seq-some (lambda (f) (file-exists-p (expand-file-name f dir))) files))))

(defun +my/biome-p ()
  (+my/project-has-p "biome.json" "biome.jsonc"))

(defun +my/prettier-p ()
  (or (apply #'+my/project-has-p
             (append '(".prettierrc")
                     (mapcar (lambda (e) (concat ".prettierrc." e))
                             '("json" "json5" "yaml" "yml" "toml" "js" "cjs" "mjs" "ts" "cts" "mts"))
                     (mapcar (lambda (e) (concat "prettier.config." e))
                             '("js" "cjs" "mjs" "ts" "cts" "mts"))))
      (locate-dominating-file
       default-directory
       (lambda (dir)
         (let ((pkg (expand-file-name "package.json" dir)))
           (and (file-exists-p pkg)
                (with-temp-buffer
                  (insert-file-contents pkg)
                  (ignore-errors
                    (gethash "prettier" (json-parse-buffer))))))))))

(add-hook! 'apheleia-inhibit-functions
  (defun +my/no-formatter-config-p ()
    "Skip formatting in projects without a Biome or Prettier config."
    (not (or (+my/biome-p) (+my/prettier-p)))))

(add-hook! '(js-mode-hook js-ts-mode-hook typescript-ts-mode-hook tsx-ts-mode-hook
             json-mode-hook json-ts-mode-hook css-mode-hook css-ts-mode-hook)
  (defun +my/use-biome-h ()
    (when (+my/biome-p)
      (setq-local apheleia-formatter 'biome))))

;;; TypeScript
;; TypeScript 7 ships its own language server; 6 and earlier use ts-ls.
(defun +my/ts7-bin ()
  "Return the path to the project's tsc if it is TypeScript 7 or later."
  (when-let* ((root (locate-dominating-file
                     (or buffer-file-name default-directory)
                     "node_modules/typescript/package.json"))
              (dir (expand-file-name "node_modules/" root))
              (version (with-temp-buffer
                         (insert-file-contents (expand-file-name "typescript/package.json" dir))
                         (gethash "version" (json-parse-buffer))))
              ((>= (string-to-number version) 7)))
    (expand-file-name ".bin/tsc" dir)))

(after! lsp-mode
  (setq lsp-eslint-enable nil)          ; ESLint runs through flycheck, see below
  (lsp-register-client
   (make-lsp-client
    :server-id 'ts7
    :priority 10
    :new-connection (lsp-stdio-connection
                     (lambda () (list (or (+my/ts7-bin) "tsc") "--lsp" "--stdio")))
    :activation-fn (lambda (file &rest _)
                     (and (string-match-p "\\.[cm]?[jt]sx?\\'" file)
                          (+my/ts7-bin)))))
  ;; Tailwind runs alongside the TypeScript server
  (setq lsp-tailwindcss-add-on-mode t
        lsp-tailwindcss-server-path (or (executable-find "tailwindcss-language-server") "")
        lsp-tailwindcss-major-modes '(web-mode html-mode css-mode css-ts-mode
                                      js-ts-mode tsx-ts-mode)))

;;; ESLint: use the project's version and config
(add-hook! '(js-mode-hook js-ts-mode-hook typescript-ts-mode-hook tsx-ts-mode-hook)
  (defun +my/use-project-eslint-h ()
    (when-let* ((root (locate-dominating-file default-directory "node_modules/.bin/eslint")))
      (setq-local flycheck-javascript-eslint-executable
                  (expand-file-name "node_modules/.bin/eslint" root)))))

(after! lsp-diagnostics
  (lsp-diagnostics-flycheck-enable)
  (flycheck-add-next-checker 'lsp 'javascript-eslint))

;;; Keybindings carried over from nvim (NvChad and Snacks)
(map! ;; Move between panes: tree, code, terminal
      :n "C-h" #'evil-window-left
      :n "C-j" #'evil-window-down
      :n "C-k" #'evil-window-up
      :n "C-l" #'evil-window-right

      ;; Cycle through open files
      :n "TAB"       #'next-buffer
      :n [tab]       #'next-buffer
      :n [backtab]   #'previous-buffer

      :ni "C-s" #'save-buffer
      :n  "C-n" #'+treemacs/toggle

      ;; Toggle the bottom terminal. Terminals that don't send Option as Alt
      ;; type "˙" for Option+h, so accept both.
      :ni "M-h" #'+vterm/toggle
      :ni "˙"   #'+vterm/toggle
      (:after vterm
       :map vterm-mode-map
       :ni "M-h" #'+vterm/toggle
       :ni "˙"   #'+vterm/toggle
       :i  "C-x" #'evil-normal-state)
      (:after treemacs
       :map (treemacs-mode-map evil-treemacs-state-map)
       "C-h" #'evil-window-left
       "C-j" #'evil-window-down
       "C-k" #'evil-window-up
       "C-l" #'evil-window-right
       "C-n" #'+treemacs/toggle)

      :leader
      :desc "File tree" "e" #'+treemacs/toggle
      (:prefix "f"
       :desc "Find file"            "f" #'projectile-find-file
       :desc "Search text"          "w" #'+default/search-project
       :desc "Open buffers"         "b" #'switch-to-buffer
       :desc "Recent files"         "o" #'recentf-open-files
       :desc "Search in this file"  "z" #'consult-line))

;; jk leaves insert mode, as in nvim
(setq evil-escape-key-sequence "jk"
      evil-escape-delay 0.2)

;; Cursor shape per mode: block in normal, bar in insert, underline in visual
(setq evil-normal-state-cursor 'box
      evil-insert-state-cursor 'bar
      evil-visual-state-cursor 'hbar)
(use-package! evil-terminal-cursor-changer
  :hook (tty-setup . evil-terminal-cursor-changer-activate)
  :init
  ;; Detection reads the server's environment, not the client's, so skip it
  (setq evil-terminal-cursor-changer-term-type-override 'xterm)
  ;; Give the shell its default cursor back when the client closes
  (add-hook! 'delete-terminal-functions
    (defun +tty-reset-cursor-h (terminal)
      (when (eq (terminal-live-p terminal) t)
        (send-string-to-terminal "\e[0 q" terminal)))))

;; Yank and paste through the macOS clipboard in the terminal too
(use-package! xclip
  :hook (tty-setup . xclip-mode))

;; Show errors soon after typing stops (Doom waits 1s)
(after! flycheck
  (setq flycheck-idle-change-delay 0.3))

;; Show terminal output right away (vterm waits 0.1s by default)
(setq vterm-timer-delay 0.01)

;; Don't watch every folder of a project: in React Native apps that means
;; thousands of Pods folders. tsserver already watches the files it needs.
(setq lsp-enable-file-watchers nil)

;; A stray number before an insert (11111i) repeats the text that many times and
;; freezes Emacs. Ignore counts nobody types on purpose.
(defun +my/cap-insert-count-a (&rest _)
  "Drop an accidental, huge repeat count when leaving insert state."
  (when (and (integerp evil-insert-count) (> evil-insert-count 200))
    (message "Ignored repeat count %d" evil-insert-count)
    (setq evil-insert-count nil)))
(advice-add 'evil-cleanup-insert-state :before #'+my/cap-insert-count-a)

;; Mouse in the terminal: scroll and click in Emacs instead of tmux copy mode
(add-hook 'tty-setup-hook #'xterm-mouse-mode)
;; Emacs 30.1 can crash here if the mouse moves while a client is closing. This
;; only draws hover highlights, so skip it.
(advice-add 'display--update-for-mouse-movement :override #'ignore)

;; Closing a client kills its workspace's buffers. By then the client can no
;; longer answer "modified; kill anyway?", which blocks the whole server, so
;; keep files with unsaved changes open instead of asking.
(defun +my/keep-unsaved-buffers-a (fn &rest args)
  "Call FN with ARGS without killing buffers that have unsaved changes."
  (let ((kill-buffer-query-functions
         (cons (lambda () (not (and buffer-file-name (buffer-modified-p))))
               kill-buffer-query-functions)))
    (apply fn args)))
(advice-add '+workspaces-delete-associated-workspace-h
            :around #'+my/keep-unsaved-buffers-a)

;; In the terminal, make :q and :qa close this client as Vim would. By default
;; they fall through to killing the whole server, behind a prompt that may not
;; be visible.
(defun +my/close-client (buffers force)
  "Close this terminal client. BUFFERS with changes block it unless FORCE.
With FORCE, the unsaved changes in BUFFERS are discarded, as in Vim."
  (let ((unsaved (seq-filter (lambda (b) (and (buffer-file-name b)
                                              (buffer-modified-p b)))
                             buffers)))
    (if (and unsaved (not force))
        (user-error "Unsaved changes in %s (:w saves, add ! to discard)"
                    (mapconcat #'buffer-name unsaved ", "))
      (dolist (buffer unsaved)
        (with-current-buffer buffer
          (if (file-exists-p buffer-file-name)
              (revert-buffer t t)
            (set-buffer-modified-p nil)
            (kill-buffer))))
      (delete-frame nil t))))

(defun +my/terminal-client-p ()
  "Return non-nil in a frame opened by emacsclient -t."
  (and (frame-parameter nil 'client) (not (display-graphic-p))))

(defun +my/evil-quit-a (fn &optional force)
  "Close the client when quitting its last window; otherwise call FN."
  (if (and (+my/terminal-client-p)
           (<= (length (seq-remove (lambda (w) (window-parameter w 'no-other-window))
                                   (window-list nil 'no-minibuf)))
               1))
      (+my/close-client (list (current-buffer)) force)
    (funcall fn force)))
(advice-add 'evil-quit :around #'+my/evil-quit-a)

(defun +my/evil-quit-all-a (fn &optional force)
  "Close only this client; otherwise call FN."
  (if (+my/terminal-client-p)
      (+my/close-client (doom-buffer-list) force)
    (funcall fn force)))
(advice-add 'evil-quit-all :around #'+my/evil-quit-all-a)

;; Completion popup: show it quickly (Doom waits 0.4s on macOS)
(after! company
  (setq company-idle-delay 0.15))

;; Spell checking in English
(setq ispell-dictionary "en_US")
