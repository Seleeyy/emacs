;;; init.el

;; pm
(require 'package)
(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("gnu"   . "https://elpa.gnu.org/packages/")))

(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t)

(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file 'noerror)

;; ui
(use-package emacs
  :init
  (menu-bar-mode -1)
  (tool-bar-mode -1)
  (scroll-bar-mode -1)
  (setq inhibit-startup-screen t)
  
  (set-face-attribute 'default nil :family "Iosevka" :height 120)

  (load-theme 'tango-dark t)

  (setq enable-recursive-minibuffers t
        completion-ignore-case t)

  ;; binds
  (global-set-key (kbd "<f5>") #'compile))

;; preferences
(use-package compile
  :ensure nil
  :custom
  (compilation-read-command t)
  (compilation-scroll-output t))

(use-package vertico
  :init
  (vertico-mode))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))

;;; end
