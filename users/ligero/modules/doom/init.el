(doom! :completion
       (company +childframe)
       (vertico +icons)

       :ui
       doom
       doom-dashboard
       hl-todo
       modeline
       neotree
       ophints
       (popup +defaults)
       treemacs

       :editor
       (evil +everywhere)
       file-templates
       fold
       snippets

       :emacs
       dired
       electric
       ibuffer
       undo
       vc

       :term
       vterm

       :checkers
       syntax
       (spell +flyspell)

       :tools
       (eval +overlay)
       lookup
       magit

       :lang
       emacs-lisp
       (nix +lsp)
       (go +lsp)
       json
       markdown
       (org +pretty)
       sh

       :app
       calendar

       :config
       (default +bindings +smartparens))
