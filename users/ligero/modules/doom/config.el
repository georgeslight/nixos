;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

(setq user-full-name "ligero"
      user-mail-address "ligeros@tb.pro")
(use-package tokyonight-themes
  :vc (:url "https://github.com/xuchengpeng/tokyonight-themes")
  :config
  (load-theme 'tokyonight-moon :no-confirm))

(setq doom-theme 'doom-one)
(setq display-line-numbers-type t)
(setq org-directory "~/org/")
