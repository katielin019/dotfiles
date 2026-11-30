;;; init.el -*- lexical-binding: t; -*-

(add-to-list 'load-path
             (expand-file-name "lisp" user-emacs-directory))

;; Keep automatically generated customizations separate
(setq custom-file
      (expand-file-name "custom.el" user-emacs-directory))

;; Load configuration modules
(require 'init-core)
(require 'init-packages)
(require 'init-mac)
(require 'init-org)
(require 'init-programming)

;; Load saved customizations
(load custom-file 'noerror)
