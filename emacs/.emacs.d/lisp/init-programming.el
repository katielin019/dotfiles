;;; init-programming.el -*- lexical-binding: t; -*-

;;; Haskell

(let ((ghcup-path (expand-file-name "~/.ghcup/bin")))
    (when (file-directory-p ghcup-path)
          (setenv "PATH"
                              (concat ghcup-path ":" (getenv "PATH")))
              (add-to-list 'exec-path ghcup-path)))

(provide 'init-programming)
