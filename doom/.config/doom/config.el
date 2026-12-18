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
(after! org
        (setq org-log-done 'time))

(after! org
        (setq org-todo-keywords
            '((sequence 
                "TODO(t)" "NEXT(n)" "WAITING(w)"
                "|"
                "DONE(d)" "CANCELLED(c@)"))))

;; task styling
(after! org
        ;; CANCELLED keyword
        (defface my/org-cancelled
            '((t (:foreground "#9399a4"
                  :weight bold
                  :strike-through t)))
            "Face for cancelled Org task keywords.")

        (setf (alist-get "CANCELLED"
                         org-todo-keyword-faces
                         nil nil #'equal)
              'my/org-cancelled)
        
        ;; CANCELLED headline
        (font-lock-add-keywords
          'org-mode
          '(("^\\*+ +CANCELLED +\\(.*\\)$"
             1 '(:inherit default :weight bold) prepend))
          'append))

;; filter org-agenda
(after! org-agenda
        (setq org-agenda-skip-function-global
              (lambda ()
                (org-agenda-skip-entry-if 'todo '("CANCELLED")))))

;; set archive location
(after! org
        (setq org-archive-location
              (concat (file-name-as-directory org-directory)
                      "archive.org::")))

;; modeline settings
(setq doom-modeline-buffer-file-name-style 'relative-to-project)
