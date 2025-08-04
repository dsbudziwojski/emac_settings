(require 'package)
(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))
(setq package-enable-at-startup nil)
(package-initialize)

;; -------------
;; CLEAN UP stuff
;; --------------
(when (fboundp 'tool-bar-mode)   (tool-bar-mode  -1))
(when (fboundp 'menu-bar-mode)   (menu-bar-mode  -1))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))

(when (fboundp 'pixel-scroll-precision-mode)
  (pixel-scroll-precision-mode +1))
(setq-default window-divider-default-right-width 1
              window-divider-default-bottom-width 1)
(window-divider-mode 1)




;; ----------------------
;; LSPs
;; ----------------------

(use-package lsp-mode
  :ensure t
  :commands (lsp lsp-deferred)
  :hook ((python-mode . lsp-deferred)
         (c-mode      . lsp-deferred)
         (c++-mode    . lsp-deferred)
         (js-mode     . lsp-deferred)
         (typescript-mode . lsp-deferred)
         (go-mode     . lsp-deferred)
         (rust-mode   . lsp-deferred))
  :init
  (setq lsp-keymap-prefix "C-c l"
        read-process-output-max (* 1024 1024))
  :config
  (lsp-enable-which-key-integration t))

(use-package lsp-ui
  :ensure t
  :after lsp-mode
  :hook (lsp-mode . lsp-ui-mode))

(use-package company
  :ensure t
  :hook (lsp-mode . company-mode)
  :config
  (setq company-minimum-prefix-length 1
        company-idle-delay 0.1
        company-backends '(company-capf)))



;; ----------------------
;; TREEMACS
;; ----------------------
 (use-package treemacs
      :ensure t)

;; -------------------------
;; LINE NUMBERS PERMANENT
;; ------------------------
(global-display-line-numbers-mode +1)

;; ---------------------------
;; CENTAUR TAB
;; ---------------------------
(use-package centaur-tabs
  :demand
  :config
  (centaur-tabs-mode t)
  :bind
  ("C-<prior>" . centaur-tabs-backward)
  ("C-<next>" . centaur-tabs-forward))

;; ----------------------------
;; NERD ICONS
;; ----------------------------
(use-package nerd-icons
  ;; :custom
  ;; The Nerd Font you want to use in GUI
  ;; "Symbols Nerd Font Mono" is the default and is recommended
  ;; but you can use any other Nerd Font if you want
  ;; (nerd-icons-font-family "Symbols Nerd Font Mono")
 )

;; -------------------------------
;; DOOM MODELINE
;; ------------------------------

(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1))

;; ---------------------------------
;; DOOM THEMES
;; ---------------------------------

(use-package doom-themes
  :ensure t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  ;; for treemacs users
  (doom-themes-treemacs-theme "doom-atom") ; use "doom-colors" for less minimal icon theme
  :config
  (load-theme 'doom-one t)

  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Enable custom neotree theme (nerd-icons must be installed!)
  (doom-themes-neotree-config)
  ;; or for treemacs users
  (doom-themes-treemacs-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
