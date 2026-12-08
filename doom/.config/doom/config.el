;; startup
(setq default-directory "~/org/")

;; set initial frame size
(add-to-list 'initial-frame-alist '(fullscreen . maximized))

;; theme and fonts
(setq doom-theme 'modus-operandi)

(setq doom-font
      (font-spec :family "JetBrains Mono" :size 14)

      doom-variable-pitch-font
      (font-spec :family "Helvetica Neue" :size 15))

;; window separation and spacing
(setq window-divider-default-right-width 1
      window-divider-default-bottom-width 1
      window-divider-default-places t)

(window-divider-mode 1)

(setq-default line-spacing 0.15)

;; set org directory
(setq org-directory
      (expand-file-name "~/org"))

;; configure agenda
(after! org
        (setq org-agenda-files
              (mapcar
                (lambda (file)
                  (expand-file-name file org-directory))
                '("inbox.org"
                  "calendar.org"
                  "routines.org"))

              org-default-notes-file
              (expand-file-name "inbox.org" org-directory)))

;; preserve habit tracking
(after! org
        (add-to-list 'org-modules 'org-habit)
        (require 'org-habit))

;; task management
(setq org-log-done 'time)

(setq org-todo-keywords
      '((sequence "TODO(t)" "NEXT(n)" "WAITING(w)" "|" "DONE(d)" "CANCELLED(c@)")))

;; editing and appearance
(setq org-hide-emphasis-markers t)

(setq org-todo-keyword-faces
      '(("CANCELLED" . (:foreground "gray" :weight bold))))
