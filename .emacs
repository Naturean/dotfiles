;; -*- lexical-binding: t; -*-

;; Custom configuration modified by emacs itself.
(setq custom-file "~/.emacs.custom.el")
(load-file custom-file)

;; Mirrors for package archives.
(setq package-archives '(("gnu"    . "https://mirrors.tuna.tsinghua.edu.cn/elpa/gnu/")
                         ("nongnu" . "https://mirrors.tuna.tsinghua.edu.cn/elpa/nongnu/")
                         ("melpa"  . "https://mirrors.tuna.tsinghua.edu.cn/elpa/melpa/")))
(package-initialize)

;; Require packages, install if not installed.
(load-file "~/.emacs.rc.el")
(rc/require-theme 'atom-one-dark)

;; Fix atom-one-dark zooming bug.
(set-face-attribute 'line-number nil :inherit '(shadow default))
(set-face-attribute 'line-number-current-line nil :inherit 'line-number)

;; Interface configurations.
(menu-bar-mode 0)
(tool-bar-mode 0)
(scroll-bar-mode 0)
(global-display-line-numbers-mode 1)
(toggle-frame-maximized)

;; Disable easily-touched mouse actions.
(global-unset-key (kbd "C-<down-mouse-1>"))
(global-unset-key (kbd "C-<down-mouse-3>"))
(global-unset-key (kbd "C-<wheel-down>"))
(global-unset-key (kbd "C-<wheel-up>"))

;; Window movement keybindings.
(windmove-default-keybindings)

;; Ido mode
(ido-mode 1)
(ido-everywhere 1)
(setq ido-enable-flex-matching t)

(rc/require 'ido-completing-read+)
(require 'ido-completing-read+)
(ido-ubiquitous-mode 1)

(rc/require 'smex)
(global-set-key (kbd "M-x") 'smex)

;; Set custom variables.
(setopt display-line-numbers-type 'relative
        duplicate-line-final-position 1
        inhibit-startup-screen t
        ring-bell-function 'ignore
        warning-minimum-level :error)

;; Magit configurations.
(rc/require 'magit)
(setq magit-diff-refine-hunk 'all)

;; Move auto-save files to .emacs.d
(setq auto-save-file-name-transforms
      `((".*" "~/.emacs.d/auto-saves/" t)))
(make-directory "~/.emacs.d/auto-saves/" t)

;; Move lock files to .emacs.d
(setq lock-file-name-transforms
      `((".*" "~/.emacs.d/locks/" t)))
(make-directory "~/.emacs.d/locks/" t)

;; Move backup files to .emacs.d
(setq backup-directory-alist '(("." . "~/.emacs.d/backups/")))

;; Fonts.
(set-face-attribute 'default nil :family "Iosevka" :width 'expanded :height 180)

;; Dired, show unman-readable units.
(setq dired-listing-switches "-alh")

;; Duplicate line functionality.
(global-set-key (kbd "C-,") 'duplicate-line)

;; Move texts.
(rc/require 'move-text)
(global-set-key (kbd "M-p") 'move-text-up)
(global-set-key (kbd "M-n") 'move-text-down)

;; Editor config.
(require 'editorconfig)
(editorconfig-mode 1)

;; Languages highlighting.
(require 'treesit)
(setq treesit-language-source-alist
      '((vue "https://github.com/ikatyang/tree-sitter-vue")
        (css "https://github.com/tree-sitter/tree-sitter-css")
        (typescript "https://github.com/tree-sitter/tree-sitter-typescript" "master" "typescript/src")
	(markdown "https://github.com/tree-sitter-grammars/tree-sitter-markdown" "split_parser" "tree-sitter-markdown/src")
        (markdown-inline "https://github.com/tree-sitter-grammars/tree-sitter-markdown" "split_parser" "tree-sitter-markdown-inline/src")
	(rust "https://github.com/tree-sitter/tree-sitter-rust")))

(defun my/ensure-treesit-grammars-installed ()
  (dolist (lang '(vue css typescript markdown markdown-inline))
    (unless (treesit-ready-p lang t)
      (message "Installing Tree-sitter grammar: %s ..." lang)
      (condition-case err
          (treesit-install-language-grammar lang)))))

(add-hook 'emacs-startup-hook #'my/ensure-treesit-grammars-installed)

;; Vue supports.
(use-package vue-ts-mode
  :vc (:url "https://github.com/8uff3r/vue-ts-mode.git"
       :rev :newest
       :vc-backend Git)
  :mode "\\.vue\\'")

;; Automatic use major mode for files.
(add-to-list 'auto-mode-alist '("\\.rs\\'" . rust-ts-mode))

;; Maximize syntax highlighting detail.
(setq treesit-font-lock-level 4)
