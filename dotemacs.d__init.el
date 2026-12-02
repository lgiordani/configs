;;; init.el --- Personal Emacs configuration -*- lexical-binding: t; -*-

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file) (load custom-file :noerror))

(require 'package)
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://melpa.org/packages/"))
      package-archive-priorities
      '(("gnu" . 10) ("nongnu" . 8) ("melpa" . 5))
      package-quickstart t)
(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setopt use-package-always-ensure t
        use-package-expand-minimally t)

(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

(require 'core-defaults)
(require 'core-keys)
(require 'ui-theme)
(require 'spell)
(require 'ui-which-key)
(require 'completion-mini)
(require 'completion-buffer)
(require 'proj)
(require 'treeview)
(require 'tabs)
(require 'multi-cursor)
(require 'editing-power)
(require 'vcs)
(require 'lsp)
(require 'snippets)
(require 'lang-python)
(require 'lang-rust)
(require 'lang-terraform)
(require 'lang-c)
(require 'lang-web)
(require 'lang-yaml)
(require 'lang-markdown)
(require 'lang-mau)
;; further requires added as each step lands

(provide 'init)
;;; init.el ends here
