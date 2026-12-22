;;; config.el -*- lexical-binding: t; -*-

;;; Apariencia (de bashbunni: Catppuccin Mocha con transparencia)
(setq catppuccin-flavor 'mocha
      doom-theme 'catppuccin
      doom-font (font-spec :family "Hack Nerd Font" :size 14)
      display-line-numbers-type t)
(add-to-list 'default-frame-alist '(alpha . (92 . 92)))

;;; General
(setq org-directory "~/org/"
      vterm-always-compile-module t)

;; 2 espacios por defecto; .editorconfig del proyecto tiene prioridad
(setq-default tab-width 2)
(setq js-indent-level 2
      typescript-ts-mode-indent-offset 2
      css-indent-offset 2)

;;; Formato al guardar
;; Biome si el proyecto lo usa; si no, Prettier. Sin config, no toca el archivo.
(defun +my/project-has-p (&rest files)
  "Devuelve la carpeta superior más cercana que tenga alguno de FILES."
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
    "Evita formatear proyectos sin config de Biome o Prettier."
    (not (or (+my/biome-p) (+my/prettier-p)))))

(add-hook! '(js-mode-hook js-ts-mode-hook typescript-ts-mode-hook tsx-ts-mode-hook
             json-mode-hook json-ts-mode-hook css-mode-hook css-ts-mode-hook)
  (defun +my/use-biome-h ()
    (when (+my/biome-p)
      (setq-local apheleia-formatter 'biome))))

;;; TypeScript
;; TypeScript 7 trae su propio servidor; con 6 o anterior se usa ts-ls.
(defun +my/ts7-bin ()
  "Ruta al tsc del proyecto si es TypeScript 7 o superior."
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
  (setq lsp-eslint-enable nil)          ; ESLint va por flycheck, más abajo
  (lsp-register-client
   (make-lsp-client
    :server-id 'ts7
    :priority 10
    :new-connection (lsp-stdio-connection
                     (lambda () (list (or (+my/ts7-bin) "tsc") "--lsp" "--stdio")))
    :activation-fn (lambda (file &rest _)
                     (and (string-match-p "\\.[cm]?[jt]sx?\\'" file)
                          (+my/ts7-bin)))))
  ;; Tailwind convive con el servidor de TypeScript
  (setq lsp-tailwindcss-add-on-mode t
        lsp-tailwindcss-server-path (or (executable-find "tailwindcss-language-server") "")
        lsp-tailwindcss-major-modes '(web-mode html-mode css-mode css-ts-mode
                                      js-ts-mode tsx-ts-mode)))

;;; ESLint: usa la versión y la config del proyecto
(add-hook! '(js-mode-hook js-ts-mode-hook typescript-ts-mode-hook tsx-ts-mode-hook)
  (defun +my/use-project-eslint-h ()
    (when-let* ((root (locate-dominating-file default-directory "node_modules/.bin/eslint")))
      (setq-local flycheck-javascript-eslint-executable
                  (expand-file-name "node_modules/.bin/eslint" root)))))

(after! lsp-diagnostics
  (lsp-diagnostics-flycheck-enable)
  (flycheck-add-next-checker 'lsp 'javascript-eslint))
;;; Atajos de tu nvim (NvChad y Snacks)
(map! ;; Moverse entre paneles: árbol, código, terminal
      :n "C-h" #'evil-window-left
      :n "C-j" #'evil-window-down
      :n "C-k" #'evil-window-up
      :n "C-l" #'evil-window-right

      ;; Tabs
      :n "TAB"       #'centaur-tabs-forward
      :n [tab]       #'centaur-tabs-forward
      :n [backtab]   #'centaur-tabs-backward

      :ni "C-s" #'save-buffer
      :n  "C-n" #'+treemacs/toggle

      ;; Terminal abajo: abre y cierra
      :ni "M-h" #'+vterm/toggle
      (:after vterm
       :map vterm-mode-map
       :ni "M-h" #'+vterm/toggle
       :i  "C-x" #'evil-normal-state)
      (:after treemacs
       :map (treemacs-mode-map evil-treemacs-state-map)
       "C-h" #'evil-window-left
       "C-j" #'evil-window-down
       "C-k" #'evil-window-up
       "C-l" #'evil-window-right
       "C-n" #'+treemacs/toggle)

      :leader
      :desc "Árbol de archivos" "e" #'+treemacs/toggle
      (:prefix "f"
       :desc "Buscar archivo"          "f" #'projectile-find-file
       :desc "Buscar texto"            "w" #'+default/search-project
       :desc "Archivos abiertos"       "b" #'switch-to-buffer
       :desc "Recientes"               "o" #'recentf-open-files
       :desc "Buscar en este archivo"  "z" #'consult-line))

;; jk sale del modo de escritura, como en tu nvim
(setq evil-escape-key-sequence "jk"
      evil-escape-delay 0.2)
