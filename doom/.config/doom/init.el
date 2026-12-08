(doom!
  :completion
  vertico

  :ui
  doom
  dashboard
  h1-todo
  modeline
  (popup +defaults)
  workspaces

  :editor
  (evil +everywhere)
  fold

  :emacs
  dired
  undo
  vc
  
  :os
  (:if IS-MAC macos)

  :lang
  emacs-lisp
  org

  :config
  (default +bindings +smartparens))
