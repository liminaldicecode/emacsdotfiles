;; MELPA
(add-to-list 'package-archives '("melpa-releases" . "https://releases.melpa.org/packages/") t)

;; Backups
(setq backup-directory-alist '(("." . "~/.emacs.d/backups")))

;; Custom
(setq custom-file (concat user-emacs-directory "custom.el"))
(when (file-exists-p custom-file)
  (load custom-file))

;; Main
(setq disabled-command-function nil)
(add-hook 'after-init-hook 'global-company-mode)
(with-eval-after-load 'company
  (define-key company-active-map (kbd "C-[") #'company-abort))

;; Theme
(load-theme 'wombat t)
(set-cursor-color "red")
(unless (display-graphic-p)
  (send-string-to-terminal "\033]12;red\007"))
(split-window-horizontally)
(doom-modeline-mode 1)
(display-time)
(show-paren-mode 1)
(menu-bar-mode 0) 
(tool-bar-mode 0)
(scroll-bar-mode 1)
(setq ring-bell-function 'ignore)
(global-display-line-numbers-mode t)
(setq display-line-numbers-type 'relative)
(setq inhibit-startup-screen t)
(setq scroll-step 3)
(electric-pair-mode 1)
(ido-mode 1)
(add-to-list 'default-frame-alist
             '(font . "DejaVuSansM Nerd Font-16"))
 (setq initial-frame-alist
       '((top . 1) (left . 1) (width . 80) (height . 55)))
(pixel-scroll-mode)
(good-scroll-mode 1)
(setq pixel-dead-time 0)
(setq pixel-resolution-fine-flag t)
(setq mouse-wheel-scroll-amount '(1))
(setq initial-frame-alist
      '((top . 1) (left . 1) (width . 80) (height . 55)))

;; GDScript Mode
(require 'gdscript-mode)
(add-hook 'gdscript-mode-hook 'eglot-ensure)
(setq gdscript-use-tab-indents t) 
(setq gdscript-indent-offset 4) 
(setq gdscript-godot-executable "/home/debian/.local/bin/godot") 
(setq gdscript-gdformat-save-and-format t)

;; Keybindings
(keymap-global-set "C-c d" 'duplicate-line)
;; Multiple cursors
(keymap-global-set "C->" 'mc/mark-next-like-this)
(keymap-global-set "C-<" 'mc/mark-previous-like-this)
(keymap-global-set "C-c C-<" 'mc/mark-all-like-this)
(keymap-global-set "C-c m" 'mc/mark-all-dwim)
