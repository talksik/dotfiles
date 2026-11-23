;; -*- lexical-binding: t; -*-

(require 'notmuch)
(setq sendmail-program "msmtp"
      message-send-mail-function 'message-send-mail-with-sendmail
      mail-specify-envelope-from t
      message-sendmail-envelope-from 'header
      mail-envelope-from 'header)

(setq notmuch-fcc-dirs "Proton/Sent +sent")

(keymap-global-set "C-c n m" 'notmuch)
(global-set-key (kbd "C-c n r")
                (lambda ()
                  (interactive)
                  (async-shell-command "mbsync -a && notmuch new")))

;; (add-hook 'message-mode-hook
;;           (lambda ()
;;             (auto-fill-mode -1)
;;             (visual-line-mode 1)))
