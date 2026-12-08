;;; init-org.el -*- lexical-binding: t; -*-

(require 'org)

;;; Files and directories

(setq org-directory "~/org/")
(setq org-agenda-files '("~/org/calendar.org"
                         "~/org/routines.org"
                         "~/org/inbox.org"
                         "~/org/log.org"))
(setq org-default-notes-file
      (expand-file-name "inbox.org" org-directory))

;;; Task management

(setq org-log-done 'time)

(setq org-todo-keywords
      '((sequence "TODO" "IN-PROGRESS" "WAITING" "|" "DONE")))

;;; Editing and appearance

(setq org-return-follows-link t)
(setq org-hide-emphasis-markers t)

(add-hook 'org-mode-hook #'visual-line-mode)

;;; Global Org shortcuts

(global-set-key (kbd "C-c l") #'org-store-link)
(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)

;;; Mode-specific shortcuts

(define-key org-mode-map (kbd "C-c <up>") #'org-priority-up)
(define-key org-mode-map (kbd "C-c <down>") #'org-priority-down)

;;; Babel

(org-babel-do-load-languages
  'org-babel-load-languages
  '((shell . t)
    (C . t)
    (css . t)
    (haskell . t)
    (java . t)
    (ruby . t)
    (emacs-lisp . nil)))

(provide 'init-org)
