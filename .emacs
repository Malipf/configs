;; ----------------------------
;; Basic UI tweaks
;; ----------------------------
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(global-display-line-numbers-mode 1)
(column-number-mode 1)

;; ----------------------------
;; Package setup
;; ----------------------------
(require 'package)
(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu"   . "https://elpa.gnu.org/packages/")))
(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

;; Install required packages if missing
(dolist (pkg '(lsp-mode lsp-haskell haskell-mode))
  (unless (package-installed-p pkg)
    (package-install pkg)))

;; ----------------------------
;; Theme: GitHub Dark
;; ----------------------------
(load-theme 'wombat t)

;; ----------------------------
;; LSP Haskell
;; ----------------------------
(require 'lsp)
(require 'lsp-haskell)
(add-hook 'haskell-mode-hook #'lsp)

;; ----------------------------
;; Haskell-mode fine-grained syntax highlighting
;; ----------------------------
(custom-set-faces
 '(haskell-constructor-face ((t (:foreground "#d73a49"))))
 '(haskell-field-face ((t (:foreground "#6f42c1"))))
 '(haskell-type-face ((t (:foreground "#005cc5"))))
 '(haskell-keyword-face ((t (:foreground "#e36209" :weight bold))))
 '(haskell-function-name-face ((t (:foreground "#22863a"))))
 '(haskell-variable-name-face ((t (:foreground "#6a737d"))))
 '(haskell-module-face ((t (:foreground "#6f42c1" :weight bold))))
 '(haskell-imported-module-face ((t (:foreground "#005cc5"))))
 '(haskell-warning-face ((t (:underline t :foreground "#dbab09"))))
 '(haskell-error-face ((t (:underline t :foreground "#d73a49"))))
 '(haskell-doc-face ((t (:foreground "#6a737d" :slant italic))))
 '(haskell-pragma-face ((t (:foreground "#b31d28" :weight bold)))))

;; ----------------------------
;; Optional: enable Haskell interactive mode features
;; ----------------------------
(add-hook 'haskell-mode-hook 'interactive-haskell-mode)
