;; -*- lexical-binding: t; -*-
(setq package-archives
      '(("gnu" . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))
(package-initialize)

(tool-bar-mode -1)
(menu-bar-mode -1)
(load-theme 'leuven t)
(scroll-bar-mode -1)

(unless (package-installed-p 'evil)
  (package-refresh-contents)
  (package-install 'evil))
(require 'evil)
(evil-mode 0)

(setq display-line-numbers-type 'visual)

(set-face-attribute 'default nil :height 150)

(global-set-key (kbd "C-x C-b") 'ibuffer)

(global-auto-revert-mode 1)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(create-lockfiles nil)
 '(display-line-numbers-type 'relative)
 '(org-agenda-files '("~/Documents/org/inbox.org"))
 '(package-selected-packages '(evil magit markdown-mode org-download org-roam)))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(setq project-vc-extra-root-markers '(".project"))

(setq org-startup-indented t)

(load "~/.emacs.d/init.el")
