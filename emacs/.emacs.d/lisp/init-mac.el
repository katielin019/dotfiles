;;; init-mac.el -*- lexical-binding: t; -*-

;;; Modifier keys

(when (eq system-type 'darwin)
  (setq ns-command-modifier 'control
        ns-option-modifier 'meta
        ns-control-modifier 'super
        ns-function-modifier 'hyper))

;; To be configured.

;;; Global shortcuts

;; To be configured.

(provide 'init-mac)
